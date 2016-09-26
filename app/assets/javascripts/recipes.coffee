# Place all the behaviors and hooks related to the matching controller here.
# All this logic will automatically be available in application.js.
# You can use CoffeeScript in this file: http://coffeescript.org/

$(document).ready ->
  # Adds a new ingredient field
  $(document).on 'click', '#add-ingredient', (e) ->
    e.preventDefault();
    $($('#new-ingredient-field').html()).insertBefore($('#new-ingredient-field'));
  # Removes ingredient field
  $(document).on 'click', 'a[name="remove-ingredient"]', (e) ->
    e.preventDefault();
    $(this).parent().parent().parent().parent().remove();
    return false;
  # Adds a new step field
  $(document).on 'click', '#add-step', (e) ->
    e.preventDefault();
    $($('#new-step-field').html()).insertBefore($('#new-step-field'));
  # Removes step field
  $(document).on 'click', 'a[name="remove-step"]', (e) ->
    e.preventDefault();
    $(this).parent().parent().parent().remove();
  # Adds a new tag field
  $(document).on 'click', '#add-tag', (e) ->
    e.preventDefault();
    $($('#new-tag-field').html()).insertBefore($('#new-tag-field'));
  # Removes tag field
  $(document).on 'click', 'a[name="remove-tag"]', (e) ->
    e.preventDefault();  
    $(this).parent().parent().parent().remove();