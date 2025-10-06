module RecipesHelper
	def short_title(title, len = 50)
		title.to_s.truncate(len)
	end
end
