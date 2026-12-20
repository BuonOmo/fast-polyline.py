# Fast Polylines

[![Build Status](https://img.shields.io/github/actions/workflow/status/BuonOmo/fast-polyline.py/test.yml?branch=main)](https://github.com/BuonOmo/fast-polyline.py/actions/workflows/test.yml)
[![PyPI](https://img.shields.io/pypi/v/fast_polyline.svg)](https://pypi.org/project/fast_polyline/)
[![CodSpeed](https://img.shields.io/endpoint?url=https://codspeed.io/badge.json)](https://app.codspeed.io/BuonOmo/fast-polyline.py?utm_source=badge)

Implementation of the [Google polyline algorithm][algorithm].

Up to 79x faster than the [polyline package][polyline].

## Benchmark

`make bench` made on a Apple M1 computer.

uv sync --reinstall-package fast_polyline

### encode

```
fast_polyline:	0.68957ns
polyline-rs:	1.3073ns
polyline:	55.0ns
fast_polyline is 79.8 times faster.
```

### decode

```
fast_polyline:	1.8117ns
polyline-rs:	1.7567ns
polyline:	34.503ns
fast_polyline is 19.0 times faster.
```


## Install

```bash
pip install fast_polyline
```

or in your `requirements.txt`:

```ruby
fast_polyline~=0.3.1
```

## Usage

```python
>>> import fast_polyline
>>> fast_polyline.encode([[38.5, -120.2], [40.7, -120.95], [43.252, -126.453]])
'_p~iF~ps|U_ulLnnqC_mqNvxq`@'
>>> fast_polyline.decode('_p~iF~ps|U_ulLnnqC_mqNvxq`@')
[(38.5, -120.2), (40.7, -120.95), (43.252, -126.453)]

```

## Advanced usage

**Use a different precision**

Default precision is `5` decimals, to use a precision of `6`:

```python
>>> fast_polyline.encode([[38.5, -120.2], [40.7, -120.95], [43.252, -126.453]], 6)
'_izlhA~rlgdF_{geC~ywl@_kwzCn`{nI'
>>> fast_polyline.decode('_izlhA~rlgdF_{geC~ywl@_kwzCn`{nI', 6)
[(38.5, -120.2), (40.7, -120.95), (43.252, -126.453)]

```

The precision max is `13`. And I advise against using it
since [it is already way too precise][xkcd].

## Contributing

```bash
git clone git@github.com:BuonOmo/fast-polyline.py
cd fast-polyline.py
make # show all commands you might need
# Implement a feature, resolve a bug...
make format
make test
git commit "feat: respect conventional commits"
# Make a PR
```

[And here's the Python C ABI doc.][python-c]

## License

Please see the LICENSE file.

[algorithm]: https://code.google.com/apis/maps/documentation/utilities/polylinealgorithm.html
[polyline]: https://github.com/frederickjansen/polyline
[xkcd]: https://xkcd.com/2170/
[python-c]: https://docs.python.org/3/c-api/index.html
