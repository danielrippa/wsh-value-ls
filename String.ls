
  do ->

    { create-error-context } = dependency 'prelude.error.Context'

    { argtype } = create-error-context 'value.String'

    string-size = (string) -> argtype '<String>' {string} ; string.length

    {
      string-size
    }