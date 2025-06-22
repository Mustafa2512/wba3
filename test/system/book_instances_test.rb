require "application_system_test_case"

class BookInstancesTest < ApplicationSystemTestCase
  setup do
    @book_instance = book_instances(:one)
  end

  test "visiting the index" do
    visit book_instances_url
    assert_selector "h1", text: "Book instances"
  end

  test "should create book instance" do
    visit book_instances_url
    click_on "New book instance"

    fill_in "Book", with: @book_instance.book_id
    fill_in "Checkout at", with: @book_instance.checkout_at
    fill_in "Due at", with: @book_instance.due_at
    fill_in "Lended by", with: @book_instance.lended_by_id
    fill_in "Purchased at", with: @book_instance.purchased_at
    fill_in "Reserved by", with: @book_instance.reserved_by_id
    fill_in "Returned at", with: @book_instance.returned_at
    fill_in "Shelfmark", with: @book_instance.shelfmark
    click_on "Create Book instance"

    assert_text "Book instance was successfully created"
    click_on "Back"
  end

  test "should update Book instance" do
    visit book_instance_url(@book_instance)
    click_on "Edit this book instance", match: :first

    fill_in "Book", with: @book_instance.book_id
    fill_in "Checkout at", with: @book_instance.checkout_at.to_s
    fill_in "Due at", with: @book_instance.due_at
    fill_in "Lended by", with: @book_instance.lended_by_id
    fill_in "Purchased at", with: @book_instance.purchased_at
    fill_in "Reserved by", with: @book_instance.reserved_by_id
    fill_in "Returned at", with: @book_instance.returned_at.to_s
    fill_in "Shelfmark", with: @book_instance.shelfmark
    click_on "Update Book instance"

    assert_text "Book instance was successfully updated"
    click_on "Back"
  end

  test "should destroy Book instance" do
    visit book_instance_url(@book_instance)
    click_on "Destroy this book instance", match: :first

    assert_text "Book instance was successfully destroyed"
  end
end
