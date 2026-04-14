def get_user_input
  puts "Please enter your string!"
  gets.chomp.downcase
end

def substrings (input, dictionary)
  input = input.split(" ")
  substring_hash = Hash.new(0)
  input.each do |item|
    for i in 0..dictionary.length - 1
      if item.include?(dictionary[i])
        substring_hash[dictionary[i]] += 1
      end
    end
  end
  substring_hash
end


def run
  dictionary = ["watermelon", "spoon", "picture of JFK", "piece of hair", "coconut", "hanger", "eye liner", "rusty nail", "CD", "sharpie", "house", "flag", "credit card", "zipper", "bananas", "magnet", "wagon", "sketch pad", "charger", "spring", "thermometer", "cinder block", "rug", "paper", "sun glasses", "shampoo", "soap", "street lights", "plate", "toe ring", "cork", "greeting card", "television", "sponge", "rubber band", "pool stick", "nail clippers", "piano", "toothbrush", "soy sauce packet", "bed", "radio", "glass", "paint brush", "knife", "sofa", "bow", "bread", "perfume", "chapter book", "face wash", "newspaper", "bag", "car", "bottle cap", "fork", "glow stick", "shirt", "tv", "toilet", "tree", "keys", "bottle", "lace", "button", "packing peanuts", "mop", "hair tie", "doll", "USB drive", "lamp shade", "couch", "bookmark", "carrots", "food", "phone", "clay pot", "truck", "candy wrapper", "deodorant", "scotch tape", "eraser", "soda can", "pants", "ice cube tray", "apple", "keyboard", "sailboat", "camera", "flowers", "stop sign", "twezzers", "shoes", "candle", "bracelet", "screw", "chair", "drawer", "beef", "lotion", "remote", "blouse", "milk", "checkbook", "leg warmers", "shawl", "mp3 player", "thread", "fake flowers", "canvas", "coasters", "buckle", "glasses", "tissue box", "nail file", "vase", "tooth picks", "socks", "air freshener", "sidewalk", "sticky note", "hair brush", "purse", "monitor", "headphones", "lamp", "ipod", "needle", "pillow", "door", "pen", "tomato", "puddle", "water bottle", "ring", "shovel", "desk", "boom box", "picture frame", "clock", "washing machine", "cup", "photo album", "thermostat", "cat", "chocolate", "sandal", "fridge", "slipper", "cookie jar", "controller", "balloon", "conditioner", "grid paper", "pencil", "book", "white out", "money", "computer", "watch", "towel", "rubber duck", "clothes", "blanket", "cell phone", "tire swing", "mouse pad", "seat belt", "chalk", "floor", "video games", "wallet", "helmet", "bowl", "toothpaste", "playing card", "clamp", "lip gloss", "key chain", "stockings", "brocolli", "window", "shoe lace", "model car", "spoon", "table", "drill press", "mirror", "teddies", "twister", "speakers", "sand-paper", "book", "robot", "alexa", "google", "wallet", "broken-window", "xbox", "box"]
  input = get_user_input
  substring = substrings(input, dictionary)
  if substring.length <= 0
    "I found no matches, please try again" if substring.length <= 1
  else
    substring
  end
end

puts run()

