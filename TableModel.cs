using System.Collections.ObjectModel;
using System.ComponentModel;

namespace MyProject.Models
{
    [Qt.Include]
    public class TableModel : INotifyPropertyChanged
    {
        private ObservableCollection<DataItem> _items;

        public TableModel()
        {
            _items = new ObservableCollection<DataItem>();

            // Add sample data
            LoadSampleData();
        }

        public ObservableCollection<DataItem> Items
        {
            get => _items;
            set
            {
                if (_items != value)
                {
                    _items = value;
                    OnPropertyChanged(nameof(Items));
                }
            }
        }

        // Optional: Method to add items from QML
        public void AddItem(string name, string color, string type)
        {
            _items.Add(new DataItem
            {
                Name = name,
                Color = color,
                Type = type
            });
        }

        // Optional: Method to remove item
        public void RemoveItem(int index)
        {
            if (index >= 0 && index < _items.Count)
            {
                _items.RemoveAt(index);
            }
        }

        // Load sample data
        private void LoadSampleData()
        {
            _items.Add(new DataItem { Name = "Apple", Color = "Red", Type = "Fruit" });
            _items.Add(new DataItem { Name = "Carrot", Color = "Orange", Type = "Vegetable" });
            _items.Add(new DataItem { Name = "Blueberry", Color = "Blue", Type = "Fruit" });
            _items.Add(new DataItem { Name = "Spinach", Color = "Green", Type = "Vegetable" });
            _items.Add(new DataItem { Name = "Strawberry", Color = "Red", Type = "Fruit" });
            _items.Add(new DataItem { Name = "Broccoli", Color = "Green", Type = "Vegetable" });

            // Add more rows as needed
            for (int i = 0; i < 5; i++)
            {
                _items.Add(new DataItem
                {
                    Name = $"Sample {i}",
                    Color = "Yellow",
                    Type = "Unknown"
                });
            }
        }

        public event PropertyChangedEventHandler PropertyChanged;

        protected virtual void OnPropertyChanged(string propertyName)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }
    }
}