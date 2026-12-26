# Command-line demo for ARA 4418 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4418"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4418.summary(lang)
puts Ara4418.privacy_note(lang)
puts
puts "== Ideas =="
Ara4418::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4418.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4418.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4418.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4418::Task.new("venue", true), Ara4418::Task.new("cake")]
guests = [Ara4418::Guest.new("Ana", 1, true), Ara4418::Guest.new("Bob", 1)]
moments = [Ara4418::Moment.new("19:00", "arrival"), Ara4418::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4418.tasks_done(tasks)}/#{tasks.size} (#{Ara4418.progress(Ara4418.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4418.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4418.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4418.budget_share(195.5, guests.size)}"
puts Ara4418.retrospective(moments, lang)
puts Ara4418.welcome("Allyson", lang)
