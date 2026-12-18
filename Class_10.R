# This is the lecture related to ggplot2  in which we are visualizing the data in R

install.packages('gapminder')
install.packages('nycflights13')

library(gapminder)
library(nycflights13)

library(ggplot2)   #gg stands for grammer of graphics
# data, aesthetics(ke x pe ye plot karo y pe ye) and geometries(like dot plot karo etc etc) are the essential part of ggplot2 to plot graph otherwise no graph form


qplot(x=hp , y=mpg , data=mtcars)
qplot(x=hp , y=mpg , data=mtcars, color=factor(cyl))
qplot(mpg , bins=15 , data=mtcars, fill=factor(cyl))

mpg


# tibble is the advance version of dataframe
ggplot(data=mpg, mapping = aes(x=displ , y=hwy, color=factor(cyl))) +
  geom_point()

ggplot(data=mpg, mapping = aes(x=displ , y=hwy, color=factor(class))) +
  geom_point() +
  scale_x_continuous(limits = c(3,6),breaks = seq(3,6,by=0.5)) +
  scale_y_continuous(limits = c(10,40))

str(mpg)

View(mpg)


ggplot(data=mpg, aes(x=class , fill = class)) +geom_bar() + scale_fill_brewer(palette = 'Set2')   # fill can fill the internal of the bar


ggplot(data=mpg, mapping = aes(x=displ , y=hwy)) +
  geom_point() +
  facet_wrap(~ class)  # wrap es class category ke alag alag graph bana dega


ggplot(data=mpg, mapping = aes(x=displ , y=hwy)) +
  geom_point() +
  facet_wrap(~ class) + 
  facet_grid(drv ~ class)


ggplot(data=mpg, mapping = aes(x=displ , y=hwy)) +
  geom_point() +
  labs(title = 'Engine size vs mile per gallon', 
       subtitle = 'Based on class', 
       x='Engine size in litres', y= 'Highway miles per gallon') +
  theme(plot.title = element_text(size = 16, face = 'bold', hjust = 0.5))


iris

library(ggplot2)

ggplot(data = iris, aes(x = Species, fill = Species)) +
  geom_bar() +
  scale_fill_brewer(palette = "Set2") + 
  labs(title = "Count of Iris Species", x = "Species", y = "Count")

ggplot(data= iris, aes (x= Petal.Length, y= Petal.Width, color= Species)) +
  geom_point() +
  scale_color_brewer(palette = "Set2") +
  labs(title = "Petal Length vs Petal Width by Species" , x = 'petal length', y= 'petal width')