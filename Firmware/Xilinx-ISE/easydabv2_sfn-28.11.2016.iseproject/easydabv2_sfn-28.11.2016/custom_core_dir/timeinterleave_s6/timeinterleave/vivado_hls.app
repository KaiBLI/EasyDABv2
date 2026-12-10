<project xmlns="com.autoesl.autopilot.project" name="timeinterleave" top="timeinterleave">
    <includePaths/>
    <libraryPaths/>
    <Simulation argv="">
        <SimFlow askAgain="false" name="csim" ldflags="-lusb-1.0" csimMode="0" lastCsimMode="0"/>
    </Simulation>
    <files xmlns="">
        <file name="../../timeinterleave_test.cpp" sc="0" tb="1" cflags=" "/>
        <file name="timeinterleave.cpp" sc="0" tb="false" cflags=""/>
    </files>
    <solutions xmlns="">
        <solution name="solution1" status="active"/>
    </solutions>
</project>

