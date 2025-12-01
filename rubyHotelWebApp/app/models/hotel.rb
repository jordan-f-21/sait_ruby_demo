require_relative 'room'
require_relative 'party'

class Hotel
  attr_reader :rooms

  def initialize(num_rooms = 3)
    @rooms = []
    create_rooms(num_rooms)
    puts "Hotel created with #{@rooms.size} rooms"
  end

  def create_rooms(n)
    (1..n).each { |i| @rooms << Room.new(i, self) }
  end

  def get_room_by_id(id)
    @rooms.find { |r| r.id == id }
  end

  # Assigns a party to the first available room; if none, party is put on waitlist
  def assign_party(party)
    return puts "Invalid party" if party.nil?
    available = @rooms.find { |r| r.party.nil? }
    if available
      available.assign_party(party)
    else
      puts "No available rooms for party #{party.id}. Adding to waitlist."
      party.add_to_waitlist
    end
  end

  def add_room
    new_id = @rooms.empty? ? 1 : (@rooms.map(&:id).max + 1)
    @rooms << Room.new(new_id, self)
    puts "Added room #{new_id}"
  end

  # Removes a room by its room id (not array index)
  def remove_room_by_id(id)
    room = get_room_by_id(id)
    if room.nil?
      puts "No room with id #{id}"
    elsif room.party
      puts "Cannot remove room #{id}. It is currently occupied."
    else
      @rooms.delete(room)
      puts "Removed room #{id}"
    end
  end

  def list_assignments
    puts "Parties assigned to rooms:"
    @rooms.sort_by(&:id).each do |room|
      if room.party
        puts "Room #{room.id}: Party #{room.party.id}"
      else
        puts "Room #{room.id}: (empty)"
      end
    end
  end

  def list_waitlist
    puts "Parties on waitlist:"
    if Party.parties_without_room.empty?
      puts "- (none)"
    else
      Party.parties_without_room.each do |p|
        puts "- Party #{p.id} (#{p.size} guests)"
      end
    end
  end
end