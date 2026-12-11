require_relative "judgement"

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

result = nil
result_amh = nil

while result.nil? || result == Result::DRAW
  puts "
  じゃんけん...
  0（グー）1（チョキ）2（パー）3（戦わない）
  "

  begin
    user_hand = gets.to_i
    raise ArgumentError, "0~3を入力してください" unless JankenHands::HANDS.include?(user_hand) 
  end

  return if user_hand == JankenHands::NOT_FIGHT
  cpu_hand = rand(3)
  result = judgeJanken(user_hand: user_hand, cpu_hand:cpu_hand)  
  puts "
  ---------------
  あなた: #{JankenHands::LABELS[user_hand]}
  相手: #{JankenHands::LABELS[cpu_hand]}
  ---------------
  "
end

puts "
あっち向いて...
 0（上）1（下）2（左）3（右）
"

user_direction = gets.to_i
cpu_direction = rand(4)
result_amh = judgeAcchiMuiteHoi(user_direction: user_direction, cpu_direction: cpu_direction)

puts "
ホイ！
あなた: #{Direction::LABELS[user_direction]} 
相手: #{Direction::LABELS[cpu_direction]}
"

#------------------------------------------------
puts result