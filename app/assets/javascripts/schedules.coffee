# Place all the behaviors and hooks related to the matching controller here.
# All this logic will automatically be available in application.js.
# You can use CoffeeScript in this file: http://coffeescript.org/

$(document).ready ->
  # Adds a new meal field
  $(document).on 'click vclick', 'a[name="add-meal"]', (e) ->
    e.preventDefault()
    $($('#new-meal-field').html()).insertAfter($(this))
    return false
  # Removes meal field
  $(document).on 'click vclick', 'a[name="remove-meal"]', (e) ->
    e.preventDefault()
    $card = $(this).parent().parent().parent().parent()
    $card.prev().remove()
    $card.remove()
    return false

  # Adds tag field to meal
  $(document).on 'click vclick', 'a[name="add-tag"]', (e) ->
    e.preventDefault()
    $newTagField = $(this).prev().find('[name="new-tag-field"]')
    $newTagFieldHtml = $($newTagField.html())
    $field = $newTagFieldHtml.insertBefore($newTagField)

    $(document).trigger('nestedfield:added', [$field, 'tag'])

    return false

  $(document).on 'nestedfield:added', (e, field, type) ->
    #
    
  $(document).on 'click vclick', 'a[name="change-meal-settings"]', (e) ->
    e.preventDefault()
    $(this).parent().parent().next().toggle()    
    return false