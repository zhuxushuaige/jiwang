from pathlib import Path

root = Path(__file__).resolve().parent
source = (root.parent / "up4ltl" / "model.bpl").read_text()
old_loop = "        call main();\n"
assert source.startswith("//#LTLProperty:")
assert "var hdr.paxos.inst:int;" in source
assert source.count(old_loop) == 1
assert source.count("procedure {:inline 1} main()") == 1
assert source.count("procedure mainProcedure()") == 1
body = source.split("\n", 1)[1]
for name, check in (
    ("round-safety", "hdr.paxos.inst == 0 ==> assertDummy"),
    ("reachable-step", "false"),
):
    out = root / name
    out.mkdir(exist_ok=True)
    model = body.replace(old_loop, f"        call main();\n        assert {check};\n")
    (out / "model.bpl").write_text(model)
