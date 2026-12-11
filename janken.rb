require_relative "judgement"

MSG = "0~3を入力してください"

module JankenHands
  GU = 0.freeze
  CHOKI = 1.freeze
  PA = 2.freeze
  NOT_FIGHT = 3.freeze

  HANDS = [GU, CHOKI, PA, NOT_FIGHT].freeze

  LABELS = {
    GU => "グー",
    CHOKI => "チョキ",
    PA => "パー",
    NOT_FIGHT => "戦わない"
  }.freeze
end

module Direction
  UP = 0.freeze
  DOWN = 1.freeze
  LEFT = 2.freeze
  RIGHT = 3.freeze

  DIRECTION = [UP, DOWN, LEFT, RIGHT].freeze

  LABELS = {
    UP => "上",
    DOWN => "下",
    LEFT => "左",
    RIGHT => "右"
  }.freeze
end

is_amh_finished = false

while !is_amh_finished
  result = nil
  while result.nil? || result == Result::DRAW
    puts "
    じゃんけん...
    0（グー）1（チョキ）2（パー）3（戦わない）
    "

    begin
      user_hand = Integer(gets.chomp)
    rescue ArgumentError
      puts MSG
      next
    end    

    unless JankenHands::HANDS.include?(user_hand)
      puts MSG
      next
    end

    return if user_hand == JankenHands::NOT_FIGHT
    cpu_hand = rand(3)
    result = judgeJanken(user_hand: user_hand, cpu_hand:cpu_hand)  
    puts "
    ---------------
    ポン！
    あなた: #{JankenHands::LABELS[user_hand]}
    相手: #{JankenHands::LABELS[cpu_hand]}
    ---------------
    "
  end

  while true
    puts "
    あっち向いて...
    0（上）1（下）2（左）3（右）
    "

    begin
      user_direction = Integer(gets.chomp)
    rescue ArgumentError
      puts MSG
      next  
    end  

    if Direction::DIRECTION.include?(user_direction)
      break
    end

    puts MSG
  end

  cpu_direction = rand(4)
  is_amh_finished = judgeAcchiMuiteHoi(user_direction: user_direction, cpu_direction: cpu_direction)

  puts "
  ホイ！
  あなた: #{Direction::LABELS[user_direction]} 
  相手: #{Direction::LABELS[cpu_direction]}
  "  
end

puts "あなたの#{result}"