require 'rails_helper'

feature "User wants to create a new user successfully" do
  scenario "Create a new user account" do
    visit new_user_path

    fill_in "Name", with: "Pedro"
    fill_in "Password", with: "12345678"
    fill_in "Email", with: "pedro@gmail.com"
    check "Programador"
    fill_in "Birthday", with: "2000-01-01"
    fill_in "Work time", with: "10:30"

    click_button "Create User"

    expect(page).to have_content("User was successfully created.")
    expect(page).to have_content("Pedro")
    expect(page).to have_content("12345678")
    expect(page).to have_content("pedro@gmail.com")
    expect(page).to have_content("true")
    expect(page).to have_content("2000-01-01")
    expect(page).to have_content("10:30")
  end

  scenario "User goes back to index page from show page" do
    visit new_user_path

    fill_in "Name", with: "Maria"
    fill_in "Password", with: "abcdefgh"
    fill_in "Email", with: "maria@gmail.com"
    click_button "Create User"

    click_link "Back"

    expect(page).to have_content("Users")
    expect(page).to have_content("Maria")
  end
end
