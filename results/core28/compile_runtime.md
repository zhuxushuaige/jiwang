# Compile/Runtime Integrated Report

Generated at: `2026-11-30T17:42:40`

## Case-by-case Runtime + Compile Stage Times

| spec | mode | runtime wall(s) | status | compile wall(s) | frontend prune(s) | frontend translate(s) | python harness(s) | backend total(s) |
|---|---:|---:|---|---:|---:|---:|---:|---:|
| `benchmarks/specs/bench/atp_bug.prop` | `slicing` | 28.381 | `UNSAFE` | 1.290 | 0.018 | 0.577 | 0.002 | 0.706 |
| `benchmarks/specs/bench/atp_bug.prop` | `noslicing` | 66.832 | `UNSAFE` | 2.205 | 0.000 | 0.748 | 0.003 | 1.614 |
| `benchmarks/specs/bench/atp_count_mismatch_bug.prop` | `slicing` | 38.707 | `UNSAFE` | 1.167 | 0.036 | 0.536 | 0.002 | 0.666 |
| `benchmarks/specs/bench/atp_count_mismatch_bug.prop` | `noslicing` | 120.544 | `UNSAFE` | 2.161 | 0.001 | 0.715 | 0.004 | 1.582 |
| `benchmarks/specs/bench/cheetah_slot_index_collision_bug.prop` | `slicing` | 0.876 | `UNSAFE` | 1.007 | 0.039 | 0.322 | 0.002 | 0.629 |
| `benchmarks/specs/bench/cheetah_slot_index_collision_bug.prop` | `noslicing` | 1.009 | `UNSAFE` | 1.521 | 0.000 | 0.458 | 0.002 | 0.937 |
| `benchmarks/specs/bench/ddosd_window_label_collision_bug.prop` | `slicing` | 1.814 | `UNSAFE` | 1.872 | 0.045 | 0.605 | 0.001 | 1.520 |
| `benchmarks/specs/bench/ddosd_window_label_collision_bug.prop` | `noslicing` | 1.881 | `UNSAFE` | 2.549 | 0.000 | 0.418 | 0.002 | 1.975 |
| `benchmarks/specs/bench/distcache_cm34_write_bug.prop` | `slicing` | 9.161 | `UNSAFE` | 2.255 | 0.087 | 1.572 | 0.001 | 1.899 |
| `benchmarks/specs/bench/distcache_cm34_write_bug.prop` | `noslicing` | 60.578 | `UNSAFE` | 19.344 | 0.000 | 1.847 | 0.003 | 18.980 |
| `benchmarks/specs/bench/distcache_leaf_pktloss_clone_drop_bug.prop` | `slicing` | 8.493 | `UNSAFE` | 9.001 | 0.962 | 2.061 | 0.002 | 8.414 |
| `benchmarks/specs/bench/distcache_leaf_pktloss_clone_drop_bug.prop` | `noslicing` | 24.099 | `UNSAFE` | 22.391 | 0.000 | 2.006 | 0.003 | 21.921 |
| `benchmarks/specs/bench/distcache_p2c_spineload_wraparound_bug.prop` | `slicing` | 2026.910 | `UNSAFE` | 1.195 | 0.017 | 0.374 | 0.001 | 0.844 |
| `benchmarks/specs/bench/distcache_p2c_spineload_wraparound_bug.prop` | `noslicing` | 1871.473 | `UNSAFE` | 1.314 | 0.000 | 0.373 | 0.001 | 0.867 |
| `benchmarks/specs/bench/distcache_p2c_wraparound_bug.prop` | `slicing` | 205.843 | `UNSAFE` | 1.106 | 0.018 | 0.315 | 0.001 | 0.747 |
| `benchmarks/specs/bench/distcache_p2c_wraparound_bug.prop` | `noslicing` | 258.678 | `UNSAFE` | 1.252 | 0.000 | 0.326 | 0.001 | 0.818 |
| `benchmarks/specs/bench/distcache_spine_cache_frequency_idx_bug.prop` | `slicing` | 2.762 | `UNSAFE` | 2.608 | 0.171 | 1.171 | 0.001 | 2.247 |
| `benchmarks/specs/bench/distcache_spine_cache_frequency_idx_bug.prop` | `noslicing` | 12.551 | `UNSAFE` | 11.433 | 0.000 | 1.241 | 0.002 | 11.080 |
| `benchmarks/specs/bench/fisslock_notification_cnt_wraparound_bug.prop` | `slicing` | 949.266 | `UNSAFE` | 2.915 | 0.183 | 0.798 | 0.002 | 2.504 |
| `benchmarks/specs/bench/fisslock_notification_cnt_wraparound_bug.prop` | `noslicing` | 622.442 | `UNSAFE` | 4.084 | 0.001 | 0.923 | 0.002 | 3.513 |
| `benchmarks/specs/bench/frr_bug1_unexpected_mirror.prop` | `slicing` | 34.507 | `UNSAFE` | 1.066 | 0.009 | 0.496 | 0.001 | 0.716 |
| `benchmarks/specs/bench/frr_bug1_unexpected_mirror.prop` | `noslicing` | 36.203 | `UNSAFE` | 1.081 | 0.000 | 0.458 | 0.001 | 0.726 |
| `benchmarks/specs/bench/frr_bug2_state_inconsistency.prop` | `slicing` | 67.934 | `UNSAFE` | 0.852 | 0.009 | 0.320 | 0.001 | 0.511 |
| `benchmarks/specs/bench/frr_bug2_state_inconsistency.prop` | `noslicing` | 198.318 | `UNSAFE` | 0.987 | 0.000 | 0.320 | 0.001 | 0.630 |
| `benchmarks/specs/bench/gecko_bug1_timer_loss.prop` | `slicing` | 1039.607 | `UNSAFE` | 4.349 | 0.334 | 0.521 | 0.004 | 3.990 |
| `benchmarks/specs/bench/gecko_bug1_timer_loss.prop` | `noslicing` | 325.448 | `UNSAFE` | 3.918 | 0.000 | 0.422 | 0.005 | 3.552 |
| `benchmarks/specs/bench/gecko_bug2_concurrency.prop` | `slicing` | 170.122 | `UNSAFE` | 4.533 | 0.402 | 0.447 | 0.004 | 3.953 |
| `benchmarks/specs/bench/gecko_bug2_concurrency.prop` | `noslicing` | 199.762 | `UNSAFE` | 3.994 | 0.001 | 0.457 | 0.005 | 3.632 |
| `benchmarks/specs/bench/gecko_bug3_timer_init.prop` | `slicing` | 4.656 | `UNSAFE` | 4.284 | 0.330 | 0.499 | 0.003 | 3.924 |
| `benchmarks/specs/bench/gecko_bug3_timer_init.prop` | `noslicing` | 4.382 | `UNSAFE` | 4.116 | 0.001 | 0.432 | 0.003 | 3.756 |
| `benchmarks/specs/bench/netchain_wraparound_bug.prop` | `slicing` | 123.054 | `UNSAFE` | 1.241 | 0.064 | 0.632 | 0.001 | 0.889 |
| `benchmarks/specs/bench/netchain_wraparound_bug.prop` | `noslicing` | 333.269 | `UNSAFE` | 1.620 | 0.000 | 0.653 | 0.002 | 1.276 |
| `benchmarks/specs/bench/netlock_pkt_type_bug.prop` | `slicing` | 62.678 | `UNSAFE` | 5.133 | 0.291 | 1.117 | 0.002 | 4.561 |
| `benchmarks/specs/bench/netlock_pkt_type_bug.prop` | `noslicing` | 67.393 | `UNSAFE` | 5.143 | 0.000 | 0.826 | 0.002 | 4.773 |
| `benchmarks/specs/bench/netlock_pushback_length_in_server_underflow_bug.prop` | `slicing` | 52.926 | `UNSAFE` | 2.742 | 0.143 | 1.006 | 0.002 | 2.389 |
| `benchmarks/specs/bench/netlock_pushback_length_in_server_underflow_bug.prop` | `noslicing` | 107.189 | `UNSAFE` | 5.257 | 0.000 | 0.822 | 0.002 | 4.904 |
| `benchmarks/specs/bench/netlock_release_counter_underflow_bug.prop` | `slicing` | 2.596 | `UNSAFE` | 2.956 | 0.141 | 1.226 | 0.002 | 2.609 |
| `benchmarks/specs/bench/netlock_release_counter_underflow_bug.prop` | `noslicing` | 5.592 | `UNSAFE` | 5.216 | 0.000 | 0.800 | 0.002 | 4.874 |
| `benchmarks/specs/bench/netlock_release_empty_queue_head_bug.prop` | `slicing` | 2.589 | `UNSAFE` | 2.771 | 0.142 | 0.869 | 0.002 | 2.253 |
| `benchmarks/specs/bench/netlock_release_empty_queue_head_bug.prop` | `noslicing` | 5.549 | `UNSAFE` | 5.605 | 0.000 | 1.187 | 0.002 | 5.253 |
| `benchmarks/specs/bench/netlock_release_empty_slots_overflow_bug.prop` | `slicing` | 2.571 | `UNSAFE` | 3.810 | 0.210 | 1.175 | 0.004 | 3.427 |
| `benchmarks/specs/bench/netlock_release_empty_slots_overflow_bug.prop` | `noslicing` | 5.539 | `UNSAFE` | 6.305 | 0.000 | 1.234 | 0.003 | 5.719 |
| `benchmarks/specs/bench/p4db_damper_threshold_off_by_one_bug.prop` | `slicing` | 0.566 | `UNSAFE` | 0.769 | 0.019 | 0.229 | 0.001 | 0.330 |
| `benchmarks/specs/bench/p4db_damper_threshold_off_by_one_bug.prop` | `noslicing` | 0.597 | `UNSAFE` | 0.982 | 0.000 | 0.235 | 0.002 | 0.388 |
| `benchmarks/specs/bench/p4db_router_ttl_expiry_bug.prop` | `slicing` | 0.509 | `UNSAFE` | 0.863 | 0.002 | 0.235 | 0.001 | 0.268 |
| `benchmarks/specs/bench/p4db_router_ttl_expiry_bug.prop` | `noslicing` | 0.537 | `UNSAFE` | 0.834 | 0.000 | 0.170 | 0.001 | 0.249 |
| `benchmarks/specs/bench/p4nis_bug1_forwarding_sequence_desync.prop` | `slicing` | 0.687 | `UNSAFE` | 0.946 | 0.013 | 0.286 | 0.001 | 0.368 |
| `benchmarks/specs/bench/p4nis_bug1_forwarding_sequence_desync.prop` | `noslicing` | 0.760 | `UNSAFE` | 1.208 | 0.000 | 0.464 | 0.001 | 0.637 |
| `benchmarks/specs/bench/p4nis_bug2_tunnel_state_leakage.prop` | `slicing` | 28.244 | `UNSAFE` | 1.138 | 0.012 | 0.464 | 0.001 | 0.560 |
| `benchmarks/specs/bench/p4nis_bug2_tunnel_state_leakage.prop` | `noslicing` | 36.587 | `UNSAFE` | 0.919 | 0.000 | 0.414 | 0.001 | 0.541 |
| `benchmarks/specs/bench/p4xos_bug.prop` | `slicing` | 55.944 | `UNSAFE` | 2.407 | 0.109 | 1.699 | 0.001 | 2.069 |
| `benchmarks/specs/bench/p4xos_bug.prop` | `noslicing` | 150.321 | `UNSAFE` | 3.845 | 0.000 | 1.781 | 0.005 | 3.274 |
| `benchmarks/specs/bench/p4xos_dropflag_bug.prop` | `slicing` | 63.482 | `UNSAFE` | 0.924 | 0.021 | 0.421 | 0.002 | 0.564 |
| `benchmarks/specs/bench/p4xos_dropflag_bug.prop` | `noslicing` | 69.837 | `UNSAFE` | 0.840 | 0.000 | 0.317 | 0.002 | 0.484 |
| `benchmarks/specs/bench/p4xos_majority_quorum_bug.prop` | `slicing` | 955.256 | `UNSAFE` | 0.747 | 0.020 | 0.259 | 0.005 | 0.401 |
| `benchmarks/specs/bench/p4xos_majority_quorum_bug.prop` | `noslicing` | 1031.598 | `UNSAFE` | 0.812 | 0.000 | 0.253 | 0.006 | 0.463 |

## Wraparound Stage Times (from certified manifests)

Times cover the three solver calls in the successful attempt. End-to-end wall time also includes retries and other overhead.

| spec | mode | Entry (s) | Near-wrap / Confirm (s) | Closure (s) | Stage sum (s) |
|---|---:|---:|---:|---:|---:|
| `benchmarks/specs/bench/distcache_p2c_spineload_wraparound_bug.prop` | `slicing` | 5.557 | 337.715 | 88.246 | 431.517 |
| `benchmarks/specs/bench/distcache_p2c_spineload_wraparound_bug.prop` | `noslicing` | 9.560 | 104.486 | 33.092 | 147.138 |
| `benchmarks/specs/bench/distcache_p2c_wraparound_bug.prop` | `slicing` | 6.065 | 50.585 | 31.546 | 88.196 |
| `benchmarks/specs/bench/distcache_p2c_wraparound_bug.prop` | `noslicing` | 6.060 | 52.097 | 36.060 | 94.217 |
| `benchmarks/specs/bench/fisslock_notification_cnt_wraparound_bug.prop` | `slicing` | 17.066 | 271.844 | 236.306 | 525.216 |
| `benchmarks/specs/bench/fisslock_notification_cnt_wraparound_bug.prop` | `noslicing` | 23.575 | 202.988 | 114.274 | 340.836 |
| `benchmarks/specs/bench/netchain_wraparound_bug.prop` | `slicing` | 6.557 | 26.059 | 61.729 | 94.344 |
| `benchmarks/specs/bench/netchain_wraparound_bug.prop` | `noslicing` | 7.058 | 41.119 | 241.787 | 289.964 |
