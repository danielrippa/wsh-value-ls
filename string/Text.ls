
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { control-chars: { rs, us, gs, cr, lf, sp } } = dependency 'value.string.Ascii'
    { string-replace-segment } = dependency 'value.string.Segment'
    { string-as-words } = dependency 'value.string.Whitespace'

    { argtype } = create-error-context 'value.string.Text'

    crlf = "#cr#lf"

    string-as-lines = (string) ->

      (argtype '<String>' {string})

        |> _ `string-replace-segment` [ us,   sp, yes ]
        |> _ `string-replace-segment` [ gs,   rs, yes ]
        |> _ `string-replace-segment` [ crlf, rs, yes ]
        |> _ `string-replace-segment` [ lf,   rs, yes ]

        |> (/ "#rs")

    lines-as-string = (lines, separator = lf) -> (argtype '<Array>' {lines}) * "#{ argtype '<String>' {separator} }"

    {
      string-as-lines, lines-as-string,
      string-as-words
    }