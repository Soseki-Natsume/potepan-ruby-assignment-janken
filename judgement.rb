module Result
  WIN = "勝ち".freeze
  LOSE = "負け".freeze
  DRAW = "あいこ".freeze
end

def judgeJanken(user_hand:, cpu_hand:)
  return Result::DRAW if user_hand == cpu_hand
  
  case user_hand
  when JankenHands::GU
    if cpu_hand == JankenHands::CHOKI
      return Result::WIN
    else
      return Result::LOSE  
    end
  when JankenHands::CHOKI
    if cpu_hand == JankenHands::PA
      return Result::WIN
    else
      return Result::LOSE        
    end
  when JankenHands::PA
    if cpu_hand == JankenHands::GU
      return Result::WIN
    else
      return Result::LOSE        
    end  
  end
end

def judgeAcchiMuiteHoi(user_direction:, cpu_direction:)
  if user_direction == cpu_direction
  end
end