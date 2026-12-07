# StanIO.jl

StanIO.jl reads the output files written by
[CmdStan](https://mc-stan.org/users/interfaces/cmdstan) and converts nested
variables in Stan `.csv` files (complex variables, rectangular arrays, tuples,
and mixed tuples and arrays) to Julia arrays, mainly through
[`extract_reshape`](@ref).

Tuple handling is based on `reshape.py` in Brian Ward's
[stanio](https://github.com/WardBrian/stanio) Python package.

## Usage

```julia
using StanIO

# The Stan .csv files of one run
dir = joinpath(stanio_data, "mixed_02")
csvfiles = joinpath.(dir, filter(f -> endswith(f, ".csv"), readdir(dir)))

a = extract_reshape(csvfiles, "m")                 # nested array [nsamples, nchains] of m
a[1, 1]

b = extract_reshape(csvfiles, "m"; nested = false) # a single array
b[1, 1, :, :]
```

In StanSample.jl the nested array functionality is available as
`read_samples(sm, :nesteddataframe)`, where `sm` is a `StanSampleModel`.

More examples are in the
[stanio_example.jl Pluto notebook](https://github.com/StanJulia/StanExampleNotebooks.jl/blob/main/notebooks/StanIO/stanio_example.jl)
and in the [test scripts](https://github.com/StanJulia/StanIO.jl/tree/main/test).

## API

```@autodocs
Modules = [StanIO]
```
