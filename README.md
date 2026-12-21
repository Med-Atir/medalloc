# medalloc

A dynamic memory manager written in C, working on a 10 MiB pool.
Project 06 of the Operating Systems module (M111), ESI Rabat.

**Author:** Mohammed Atir
**Supervisor:** Prof. Tarik Houichime

## Progress

- [ ] `mon_malloc()` and `mon_free()`
- [ ] First Fit, Best Fit and Worst Fit policies
- [ ] Block splitting and coalescing
- [ ] Double-free detection
- [ ] Memory map
- [ ] Extension: leak detection
- [ ] Extension: compaction

## Architecture

| Path | Role |
|---|---|
| `include/medalloc.h` | Public API |
| `include/internal.h` | Internal structures, block table |
| `src/allocator.c` | Pool, splitting, coalescing |
| `src/policies.c` | Placement policies |
| `src/map.c` | Memory map display |
| `src/leak.c` | Leak detection |
| `src/compact.c` | Compaction |
| `tests/` | Test programs |
| `scripts/` | Test and benchmark scripts |
| `data/` | Reproducible request sequences |

## Requirements (Fedora)

```bash
sudo dnf install gcc make libasan libubsan
```

## Build and run

```bash
make          # library and tests
make test     # run the tests
make asan     # tests with AddressSanitizer and UBSan
make bench    # compare the policies
make clean    # remove build/
```

## Known limitations

To be completed during testing.
