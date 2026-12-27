# Command-line demo for ARA 5405 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5405"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5405.summary(lang)
puts Ara5405.privacy_note(lang)
puts
puts "== Ideas =="
Ara5405::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5405.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5405.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5405.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5405::Task.new("venue", true), Ara5405::Task.new("cake")]
guests = [Ara5405::Guest.new("Ana", 1, true), Ara5405::Guest.new("Bob", 1)]
moments = [Ara5405::Moment.new("19:00", "arrival"), Ara5405::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5405.tasks_done(tasks)}/#{tasks.size} (#{Ara5405.progress(Ara5405.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5405.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5405.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5405.budget_share(195.5, guests.size)}"
puts Ara5405.retrospective(moments, lang)
puts Ara5405.welcome("Allyson", lang)
