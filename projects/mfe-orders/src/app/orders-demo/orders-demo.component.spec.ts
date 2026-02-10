import { ComponentFixture, TestBed } from '@angular/core/testing';

import { OrdersDemoComponent } from './orders-demo.component';

describe('OrdersDemoComponent', () => {
  let component: OrdersDemoComponent;
  let fixture: ComponentFixture<OrdersDemoComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [OrdersDemoComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(OrdersDemoComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
