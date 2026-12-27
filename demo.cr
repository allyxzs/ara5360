# Command-line demo for ARA 5360 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5360"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5360.summary(lang)
puts Ara5360.privacy_note(lang)
puts
puts "== Ideas =="
Ara5360::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5360.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5360.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5360.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5360::Task.new("venue", true), Ara5360::Task.new("cake")]
guests = [Ara5360::Guest.new("Ana", 1, true), Ara5360::Guest.new("Bob", 1)]
moments = [Ara5360::Moment.new("19:00", "arrival"), Ara5360::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5360.tasks_done(tasks)}/#{tasks.size} (#{Ara5360.progress(Ara5360.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5360.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5360.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5360.budget_share(195.5, guests.size)}"
puts Ara5360.retrospective(moments, lang)
puts Ara5360.welcome("Allyson", lang)
