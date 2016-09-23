# Place all the behaviors and hooks related to the matching controller here.
# All this logic will automatically be available in application.js.
# You can use CoffeeScript in this file: http://coffeescript.org/

$(document).ready ->
  # Adds a new ingredient field
  $('#add-ingredient').click ->
    $($('#new-ingredient-field').html()).insertBefore($('#new-ingredient-field'));
  # Adds a new step field
  $('#add-step').click ->
    $($('#new-step-field').html()).insertBefore($('#new-step-field'));
  # Removes ingredient field
  $('a[name="remove-ingredient"]').click (e) ->
    e.preventDefault();
    $(this).parent().parent().remove();
  # Removes step field
  $('a[name="remove-step"]').click (e) ->
    e.preventDefault();  
    $(this).parent().parent().remove();