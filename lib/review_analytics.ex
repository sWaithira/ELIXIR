defmodule ReviewAnalytics do
  @moduledoc """
  Documentation for `ReviewAnalytics`.
  """

  @doc """
  Get all reviews.

  ## Examples

      iex> ReviewAnalytics.get_reviews()
      :all reviews

  """
  def get_reviews do
    [
%{id: 1, user: "Alice", rating: 5, comment: "Amazing service!", date: ~D[2025-01-15]
},
%{id: 2, user: "Brian", rating: 3, comment: "Average experience.", date: ~D[2025-01-18]
},
%{id: 3, user: "Carol", rating: 4, comment: "Very good.", date: ~D[2025-01-12]
},
%{id: 4, user: "David", rating: 2, comment: "Needs improvement.", date: ~D[2025-01-10]
},
%{id: 5, user: "Eve", rating: 5, comment: "Excellent!", date: ~D[2025-01-20]
},
%{id: 6, user: "Frank", rating: 1, comment: "Terrible experience.", date: ~D[2025-01-08]
}
]
  end

  def count_reviews do
    reviews = get_reviews()
    Enum.count(reviews)
  end

  def average_rating do
    reviews = get_reviews()
    total_rating = Enum.reduce(reviews, 0, fn review, acc -> acc + review.rating end)
    count = Enum.count(reviews)
    if count > 0 do
      Float.round(total_rating / count, 2)
    else
      0
    end
  end

  def highest_rating do
    reviews = get_reviews()
    highest = Enum.max_by(reviews, fn review -> review.rating end)
    highest.rating
  end

  def lowest_rating do
    reviews = get_reviews()
    lowest = Enum.min_by(reviews, fn review -> review.rating end)
    lowest.rating
  end

    def five_star_reviews do
    reviews = get_reviews()
    Enum.filter(reviews, fn review -> review.rating == 5 end)
    end

    def filter_reviews(rating) do
    reviews = get_reviews()
    Enum.filter(reviews, fn review -> review.rating == rating end)
    end

    def sort_by_rating(order \\:asc) do
    reviews = get_reviews()
    if order == :asc do
      Enum.sort_by(reviews, fn review -> review.rating end, :asc)
    else
      Enum.sort_by(reviews, fn review -> review.rating end, :desc)
    end
end
  def sort_by_date(order \\ :asc) do
    reviews = get_reviews()
    if order == :asc do
      Enum.sort_by(reviews, fn review -> review.date end, :asc)
    else
      Enum.sort_by(reviews, fn review -> review.date end, :desc)
    end
  end
end
