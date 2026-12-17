import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

interface BlogPost {
  id: number;
  title: string;
  author: string;
  summary: string;
}

@Component({
  selector: 'app-posts',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './posts.component.html'
})
export class PostsComponent {
  posts: BlogPost[] = [
    { id: 1, title: 'Welcome to Rails & Angular', author: 'Student', summary: 'Initial course blog post.' },
    { id: 2, title: 'Working with DynamoDB', author: 'Student', summary: 'Partition and sort key examples.' }
  ];
}
