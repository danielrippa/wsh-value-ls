
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { is-nan } = dependency 'prelude.reflection.ValueType'
    { value-or-error } = dependency 'prelude.error.Value'

    { argtype } = create-error-context 'value.Number'

    string-as-number = (string) -> argtype '<String>' {string} ; number = parse-float string ; throw create-error "Invalid number value in string '#string'." if is-nan number ; number

    try-string-as-number = (string) -> value-or-error -> string-as-number string

    maximum = (one, another) -> Math.max (argtype '<Number>' {one}), (argtype '<Number>' {another})

    minimum = (one, another) -> Math.min (argtype '<Number>' {one}), (argtype '<Number>' {another})

    {
      string-as-number, try-string-as-number,
      maximum, minimum
    }