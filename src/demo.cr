# Command-line demo for ARA 4323 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4323"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4323.summary(lang)
puts Ara4323.privacy_note(lang)
puts
puts "== Ideas =="
Ara4323::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4323.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4323.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4323.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4323::Task.new("venue", true), Ara4323::Task.new("cake")]
guests = [Ara4323::Guest.new("Ana", 1, true), Ara4323::Guest.new("Bob", 1)]
moments = [Ara4323::Moment.new("19:00", "arrival"), Ara4323::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4323.tasks_done(tasks)}/#{tasks.size} (#{Ara4323.progress(Ara4323.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4323.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4323.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4323.budget_share(195.5, guests.size)}"
puts Ara4323.retrospective(moments, lang)
puts Ara4323.welcome("Allyson", lang)
