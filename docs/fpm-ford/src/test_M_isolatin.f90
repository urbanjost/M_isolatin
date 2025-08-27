program test_M_isolatin
use iso_fortran_env, only : output_unit
use M_isolatin, only : isolatin_to_unicode, unicode_to_isolatin
use M_isolatin, only : utf8_to_isolatin,    isolatin_to_utf8
implicit none
character(len=*),parameter :: g0='(*(g0))'
logical,parameter          :: T=.true.
logical,parameter          :: F=.false.
!
character(len=:),allocatable   :: astr
integer                        :: total
integer                        :: i
   total = 0

   write(*,g0)

   if(total.ne.0)then
      write(*,g0)total,'failures'
      stop 1
   endif

contains

subroutine checkit(label,aline,answer,expected)
character(len=*),intent(in) :: label
character(len=*),intent(in) :: aline
character(len=*),intent(in) :: answer
character(len=*),intent(in) :: expected
   write(*,g0)merge('PASSED','FAILED',answer.eq.expected),' ',label,':[',aline,'][',answer,'][',expected,']'
   if(answer.ne.expected)total=total+1
end subroutine checkit

subroutine checkits(label,aline,answer,expected)
character(len=*),intent(in) :: label
character(len=*),intent(in) :: aline
character(len=*),intent(in) :: answer(:)
character(len=*),intent(in) :: expected(:)
   write(*,g0)merge('PASSED','FAILED',all(answer.eq.expected)),' ',label,':[',aline,'][',answer,'][',expected,']'
   if(all(answer.ne.expected))total=total+1
end subroutine checkits

subroutine checkits_l(label,aline,answer,expected)
character(len=*),intent(in) :: label
character(len=*),intent(in) :: aline
logical,intent(in) :: answer(:)
logical,intent(in) :: expected(:)
   write(*,g0)merge('PASSED','FAILED',all(answer.eqv.expected)),' ',label,':[',aline,'][',answer,'][',expected,']'
   if(all(answer.neqv.expected))total=total+1
end subroutine checkits_l

subroutine check(label,test)
character(len=*),intent(in) :: label
logical,intent(in)          :: test
   write(*,g0)merge('PASSED','FAILED',test),' ',label
   if(.not.test)total=total+1
end subroutine check

end program test_M_isolatin
