$screens = @(
  @{ Name = '09_Shots_Screen'; Out = '09_shots_screen' },
  @{ Name = '10_Cart_Screen'; Out = '10_cart_screen' },
  @{ Name = '11_Wishlist_Screen'; Out = '11_wishlist_screen' },
  @{ Name = '12_Seller_Profile_Screen'; Out = '12_seller_profile_screen' },
  @{ Name = '13_User_Profile_Screen'; Out = '13_user_profile_screen' },
  @{ Name = '14_Search_Modal_Screen'; Out = '14_search_modal_screen' },
  @{ Name = '15_Services_Screen'; Out = '15_services_screen' },
  @{ Name = '16_Coupon_Full_Screen'; Out = '16_coupon_full_screen' },
  @{ Name = '17_Order_Confirm_Screen'; Out = '17_order_confirm_screen' },
  @{ Name = '18_Track_Your_Order_Screen'; Out = '18_track_your_order_screen' },
  @{ Name = '19_Story_Viewer_Screen'; Out = '19_story_viewer_screen' }
)

foreach ($item in $screens) {
  Write-Host "Running verification for $($item.Name)..."
  & powershell -File verify_screens.ps1 -ScreenName $item.Name -OutputFile $item.Out
}
Write-Host "All remaining screens verified!"
