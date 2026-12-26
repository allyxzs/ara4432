# Command-line demo for ARA 4432 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4432"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4432.summary(lang)
puts Ara4432.privacy_note(lang)
puts
puts "== Ideas =="
Ara4432::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4432.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4432.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4432.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4432::Task.new("venue", true), Ara4432::Task.new("cake")]
guests = [Ara4432::Guest.new("Ana", 1, true), Ara4432::Guest.new("Bob", 1)]
moments = [Ara4432::Moment.new("19:00", "arrival"), Ara4432::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4432.tasks_done(tasks)}/#{tasks.size} (#{Ara4432.progress(Ara4432.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4432.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4432.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4432.budget_share(195.5, guests.size)}"
puts Ara4432.retrospective(moments, lang)
puts Ara4432.welcome("Allyson", lang)
