# Place all the behaviors and hooks related to the matching controller here.
# All this logic will automatically be available in application.js.
# You can use CoffeeScript in this file: http://coffeescript.org/

$(document).ready ->
  # Adds a new ingredient field
  $('#add-ingredient').click (e) ->
    e.preventDefault();
    $($('#new-ingredient-field').html()).insertBefore($('#new-ingredient-field'));
  # Removes ingredient field
  $('a[name="remove-ingredient"]').click (e) ->
    e.preventDefault();
    $(this).parent().parent().remove();
  # Adds a new step field
  $('#add-step').click (e) ->
    e.preventDefault();
    $($('#new-step-field').html()).insertBefore($('#new-step-field'));
  # Removes step field
  $('a[name="remove-step"]').click (e) ->
    e.preventDefault();
    $(this).parent().parent().remove();
  # Adds a new tag field
  $('#add-tag').click (e) ->
    e.preventDefault();
    $($('#new-tag-field').html()).insertBefore($('#new-tag-field'));
  # Removes tag field
  $('a[name="remove-tag"]').click (e) ->
    e.preventDefault();  
    $(this).parent().parent().remove();