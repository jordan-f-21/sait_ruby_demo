class ApplicationRecord < ActiveRecord::Base
  require_relative 'hotel'
  require_relative 'party'
  require_relative 'room'
  require_relative 'guest'
  
  # Simple interactive CLI
  def prompt(message)
    print "#{message} "
    gets&.strip
  end
  
  puts "Welcome to the Hotel CLI"
  puts "Start by creating a hotel."
  
  num_rooms_input = prompt("Number of rooms (default 3):")
  if num_rooms_input.nil? || num_rooms_input.empty?
    num_rooms = 3
  else
    num_rooms = num_rooms_input.to_i
  end
  hotel = Hotel.new(num_rooms)
  
  parties = {}
  
  loop do
    puts "\n--Hotel App Menu--"
    puts "1) Create a party"
    puts "2) Add guest to a party"
    puts "3) Assign party to a room"
    puts "4) Remove party from a room (check out)"
    puts "5) Add a room"
    puts "6) Remove a room"
    puts "7) List room assignments"
    puts "8) List waitlist"
    puts "9) List party guests"
    puts "0) Quit"
  
    choice = prompt("Choose an option:")
    case choice
    when "1"
      partyid = prompt("Enter last name:")
      if partyid && !partyid.empty?
        party = Party.new(partyid)
        parties[partyid] = party
        puts "Created '#{partyid}' Party."
      else
        puts "Invalid party id."
      end
    when "2"
      partyid = prompt("Enter last name of party:")
      party = parties[partyid]
      if party.nil?
        puts "Party not found."
        next
      end
      guestname = prompt("Enter guest name:")
      if guestname && !guestname.empty?
        Guest.new(guestname, party)
        puts "Added guest #{guestname} to the #{partyid} party"
      else
        puts "Invalid guest name."
      end
    when "3"
      partyid = prompt("Enter exisitng party's last name:")
      party = parties[partyid]
      if party.nil?
        puts "Party not found."
        next
      end
      hotel.assign_party(party)
    when "4"
      roomid_input = prompt("Enter room id to remove party from:")
      roomid = roomid_input.to_i
      room = hotel.get_room_by_id(roomid)
      if room.nil?
        puts "Room not found."
      else
        room.remove_party
      end
    when "5"
      hotel.add_room
    when "6"
      roomid_input = prompt("Enter room id to remove:")
      roomid = roomid_input.to_i
      hotel.remove_room_by_id(roomid)
    when "7"
      hotel.list_assignments
    when "8"
      hotel.list_waitlist
    when "9"
      partyid = prompt("Enter last name to list guests of party:")
      party = parties[partyid]
      if party.nil?
        puts "Party not found."
      else
        party.list_guests
      end
    when "0"
      puts "Goodbye."
      break
    else
      puts "Unknown option. Please try again."
    end
  end 
end

