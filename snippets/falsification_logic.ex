defmodule BotArmy.Intelligence.Falsifier do
  @doc """
  Checks a new observation against a known claim to see if the claim is falsified.
  """
  def check_falsification(claim, observation) do
    case match_falsified_if(claim.falsified_if, observation) do
      true -> 
        {:falsified, "Observation matches the falsification criteria."}
      false -> 
        {:supported, "Observation does not contradict the claim."}
    end
  end

  defp match_falsified_if(criteria, observation) do
    # In a real system, this would be a deterministic check or a specialized model call
    # based on the specific 'falsified_if' criteria defined for the claim.
    String.contains?(observation, criteria)
  end
end
