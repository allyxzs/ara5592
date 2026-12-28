# Command-line demo for ARA 5592 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5592"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5592.summary(lang)
puts Ara5592.privacy_note(lang)
puts
puts "== Ideas =="
Ara5592::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5592.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5592.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5592.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5592::Task.new("venue", true), Ara5592::Task.new("cake")]
guests = [Ara5592::Guest.new("Ana", 1, true), Ara5592::Guest.new("Bob", 1)]
moments = [Ara5592::Moment.new("19:00", "arrival"), Ara5592::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5592.tasks_done(tasks)}/#{tasks.size} (#{Ara5592.progress(Ara5592.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5592.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5592.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5592.budget_share(195.5, guests.size)}"
puts Ara5592.retrospective(moments, lang)
puts Ara5592.welcome("Allyson", lang)
