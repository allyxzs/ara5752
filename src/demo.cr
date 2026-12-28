# Command-line demo for ARA 5752 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5752"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5752.summary(lang)
puts Ara5752.privacy_note(lang)
puts
puts "== Ideas =="
Ara5752::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5752.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5752.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5752.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5752::Task.new("venue", true), Ara5752::Task.new("cake")]
guests = [Ara5752::Guest.new("Ana", 1, true), Ara5752::Guest.new("Bob", 1)]
moments = [Ara5752::Moment.new("19:00", "arrival"), Ara5752::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5752.tasks_done(tasks)}/#{tasks.size} (#{Ara5752.progress(Ara5752.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5752.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5752.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5752.budget_share(195.5, guests.size)}"
puts Ara5752.retrospective(moments, lang)
puts Ara5752.welcome("Allyson", lang)
