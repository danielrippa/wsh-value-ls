
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { create-instance } = dependency 'value.Instance'

    { argtype } = create-error-context 'value.instance.behavior.ResizableRelocatable'

    create-resizable-relocatable = (top = 0, left = 0, bottom = 0, right = 0) ->

      argtype '<Number>' {top} ; argtype '<Number>' {left} ; argtype '<Number>' {bottom} ; argtype '<Number>' {right}

      instance = create-instance do

        resizing-events: notifier: <[ on-resized ]>
        relocation-events: notifier: <[ on-relocated ]>

        top:
          getter: -> top
          setter: (new-top-value) -> top := argtype '<Number>' {new-top-value} ; @relocation-events.notify <[ on-relocated ]> { top, left }

        left:
          getter: -> left
          setter: (new-left-value) -> left := argtype '<Number>' {new-left-value} ; @relocation-events.notify <[ on-relocated ]> { top, left }

        height:
          getter: -> height
          setter: (new-height-value) -> height := argtype '<Number>' {new-height-value} ; @resizing-events.notify <[ on-resized ]> { height, width }

        width:
          getter: -> width
          setter: (new-width-value) -> width := argtype '<Number>' {new-width-value} ; @resizing-events.notify <[ on-resized ]>  { height, width }

        relocate: method: (new-top-value, new-left-value) ->

          top := argtype '<Number>' {new-top-value} ; left := argtype '<Number>' {new-left-value} ; @relocation-events.notify <[ on-relocated ]> { top, left }

        resize: method: (new-height-value, new-width-value) ->

          height := argtype '<Number>' {new-height-value} ; width := argtype '<Number>' {new-width-value} ; @resizing-events.notify <[ on-resized ]>  { height, width }

      instance

    {
      create-resizable-relocatable
    }