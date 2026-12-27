# Command-line demo for ARA 5244 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5244"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5244.summary(lang)
puts Ara5244.privacy_note(lang)
puts
puts "== Ideas =="
Ara5244::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5244.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5244.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5244.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5244::Task.new("venue", true), Ara5244::Task.new("cake")]
guests = [Ara5244::Guest.new("Ana", 1, true), Ara5244::Guest.new("Bob", 1)]
moments = [Ara5244::Moment.new("19:00", "arrival"), Ara5244::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5244.tasks_done(tasks)}/#{tasks.size} (#{Ara5244.progress(Ara5244.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5244.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5244.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5244.budget_share(195.5, guests.size)}"
puts Ara5244.retrospective(moments, lang)
puts Ara5244.welcome("Allyson", lang)
