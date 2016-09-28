# Place all the behaviors and hooks related to the matching controller here.
# All this logic will automatically be available in application.js.
# You can use CoffeeScript in this file: http://coffeescript.org/

$(document).ready ->
  # Adds a new ingredient field
  $(document).on 'click vclick', '#add-ingredient', (e) ->
    e.preventDefault()
    $($('#new-ingredient-field').html()).insertBefore($('#new-ingredient-field'))
    return false
  # Removes ingredient field
  $(document).on 'click vclick', 'a[name="remove-ingredient"]', (e) ->
    e.preventDefault()
    $(this).parent().parent().parent().parent().remove()
    return false
  # Adds a new step field
  $(document).on 'click vclick', '#add-step', (e) ->
    e.preventDefault()
    $($('#new-step-field').html()).insertBefore($('#new-step-field'))
    return false
  # Removes step field
  $(document).on 'click vclick', 'a[name="remove-step"]', (e) ->
    e.preventDefault()
    $(this).parent().parent().parent().remove()
    return false
  # Adds a new tag field
  $(document).on 'click vclick', '#add-tag', (e) ->
    e.preventDefault()
    $($('#new-tag-field').html()).insertBefore($('#new-tag-field'))
    return false
  # Removes tag field
  $(document).on 'click vclick', 'a[name="remove-tag"]', (e) ->
    e.preventDefault()
    $(this).parent().parent().parent().remove()
    return false
  
  # Switches recipe index view mode to table view
  $(document).on 'click vclick', '#recipe-index-activate-table-view', (e) ->
    e.preventDefault()
    if $('#recipe-index-table-view').hasClass('hidden')
      $('#recipe-index-activate-card-view').removeClass('btn-primary').addClass('btn-secondary')
      $('#recipe-index-activate-table-view').removeClass('btn-secondary').addClass('btn-primary')
      $('#recipe-index-card-view').addClass('hidden')
      $('#recipe-index-table-view').removeClass('hidden')

    return false
  
  # Switches recipe index view mode to table view
  $(document).on 'click vclick', '#recipe-index-activate-card-view', (e) ->
    e.preventDefault()
    if $('#recipe-index-card-view').hasClass('hidden')
      $('#recipe-index-activate-table-view').removeClass('btn-primary').addClass('btn-secondary')
      $('#recipe-index-activate-card-view').removeClass('btn-secondary').addClass('btn-primary')
      $('#recipe-index-table-view').addClass('hidden')
      $('#recipe-index-card-view').removeClass('hidden')

    return false