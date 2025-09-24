
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { control-chars: { rs: record-separator }, crlf, lf } = dependency 'value.string.Ascii'
    { string-replace-segment } = dependency 'value.string.Segment'

    { argtype } = create-error-context 'value.string.Text'

    string-as-lines = (string) ->

      (argtype '<String>' {string})

        |> _ `string-replace-segment` [ crlf, record-separator, yes ]
        |> _ `string-replace-segment` [ lf,   record-separator, yes ]

        |> (/ "#record-separator")

    lines-as-string = (lines, separator = lf) -> (argtypes '<Array>' {lines}) * "#{ argtype '<String>' {separator} }"

    {
      string-as-lines, lines-as-string
    }