Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872585;
	b=oI858Rl6FwIY16YclKhAISE7roOHr3emFsKdbagaEouqUzXBUZpnGAmSHbUJhovJm9pT
	 GRNBTQIKEqtfd1tiWb17eImvXdu6cPfO9z25qz+Z4ZwcJo1KojKUdx2gbG5cvxyTC2iqa
	 Hjx9H66KmNIhVQ9hUUz2bR4WMkMBvnKP1WKY1QlJvUzFC0yZMlIIPW41PM9bg6DGlPfRi
	 WA//vx6+/arYLUL0bj+cnA/ZKBsKW/f9gmTLhJpwVl8ezoyC6qJtQJQSYnJ1LIl1uegNn
	 jmKytgz7mscDWTViSwul8iSL7FYx0LNnWa24HdW+u+USsIpewMlMJ1wj7uoQaMTyl0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vD+h0A90iYaQ6kLOn0Y4hIk3s/uOnxY21LhxAcQeFRE=;
	b=pgxjtY75ppv4ZnwYX/W+j0k7Mq0EnZnKUnTIu4ea6O777UANL2s4CTk2yLn3attFCSOB
	 yNnpot2aTenCXRor2YxWONzZ4HMt8nD/tH9836DU+zwigqPSwUNHwcYMqKrU5jSMorsmI
	 87WuiiTjY2Lj8p1j8ox0D6+l2eBPFPsndF5NgrwQfyOuxN7es4OVlhVSbKfgwoh4643zv
	 glh/8rm+tc2zXFlCOuRqu7zszYGzqF4H53mVE1bt2+uShSvj0SzPYjQETzxfCwunKgmdf
	 hRrUQfIoX3N4ZMp42yP/liZIgbB3qa4ELBYITNyhMwg0kX8KxWyMU+wQlYsHnhwc70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kVkOAYAJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFEB606A31A;
	Mon, 21 Dec 2026 17:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kVkOAYAJ
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUCYi2096808;
	Mon, 21 Dec 2026 17:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=vD+h0A
	90iYaQ6kLOn0Y4hIk3s/uOnxY21LhxAcQeFRE=; b=kVkOAYAJ5pm1mDbcXQ7qfQ
	tK4iQysiqBSwGhele3T9ZmIMiPYDFBQTV1UxQdMFI/Babr5NCEjQhhD5QeHkZ6zk
	e1m8f08Xf4940gYK6s8JwUTC7m2EyG3Zr/eAIrrq3h2weg89xfqXekohgIcdKJid
	7r3AD8nfZvmXw6EUhDHhMK5+uW7GGTH0t1xwhrFQVqWbnHN8t90ZtD3WjzzJTbw9
	JrY1e5f48lcVcK7RdMjh+Mo4pBZ+sM+8nSWqdJQ7AG/s5gql1thpm42z3xVhg7oZ
	0Htx6b74qXsnIC0AbpWSCC4VHD2/uZOilCI4znUnRBACBCwqHIVeG9we1RzqmwIA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp51u9m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:03:01 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYQun538915;
	Mon, 21 Dec 2026 17:03:00 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgwkhw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:03:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLH24F12097876
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:02:04 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D9D9E58056;
	Mon, 21 Dec 2026 17:02:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C581D58064;
	Mon, 21 Dec 2026 17:02:56 +0000 (GMT)
Received: from [9.111.129.96] (unknown [9.111.129.96])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:02:56 +0000 (GMT)
Message-ID: <9642bdca-179c-4617-81da-77d8412fedbb@linux.ibm.com>
Date: Mon, 21 Dec 2026 18:02:55 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
From: Jens Remus <jremus@linux.ibm.com>
To: Ian Rogers <irogers@google.com>, Heiko Carstens <hca@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: dylanbhatch@google.com, Steven Rostedt <rostedt@goodmis.org>,
        Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>,
        linux-s390@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
        Ulrich Weigand <ulrich.weigand@de.ibm.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
 <13a1da0c-8545-499f-8695-1dbd9e17729d@linux.ibm.com>
Content-Language: en-US
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <13a1da0c-8545-499f-8695-1dbd9e17729d@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX3Yn6lGe12zVj
 OhS9umQfSEEGTl4hs4x0t2ExPfhrPynBM7bG7jT8dA+WgB+0LCeEPSlMuivVRJqrK7jHa/YfpER
 FtUjWQQhZ49Vmx/oVok2+mhxnHVueaA=
X-Proofpoint-GUID: k-ogFc81sXgzB0B3OMbgr8ejUEwYAct9
X-Proofpoint-ORIG-GUID: pja5knMyN-cC0UggHXhkjWgzbalWhNvA
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b295bc5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=c92rfblmAAAA:8
 a=1XWaLZrsAAAA:8 a=VnNF1IyMAAAA:8 a=u_m-PZIc83FhjN0urEwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX8/eFMWM8vOLC
 HCWwanN71Z7YHpO4P33i0OOopbgSrvpJPOfdWwPYMZhx5M9XqNMuWAxt8uMZQPd35/E7EUsnbYJ
 ddrYTRUqmhdqK+N30y+yAWirsEAKTvikG2CYSOSQ9Svr2aCLTXzCdpbfssp9kBCgvp5fmu/RFvf
 UQQ7Y05ZDNGiChgamtSSPJ4kX6R3rlMfaYZ+ee2Ym4y6/Rx14hpL0SflGTtL/ngMz/m0ZkhAcIe
 HLnWG5qL43n+3WPu9wkubvPQVvy8+86P5B/driTpi8uurlXJTu1zp5s/nCHqVxUfbyiSJ9/zj+W
 6/OdJTIB1Li1rL/SO3/IHzZzcRzkDmIAKu7JwpYxB8cFU/WrO9dU4AHrJBuBxkDd3YBwxYTmZ5a
 e6Dh7HsrU/qIkZEbb4t0rGhxBuseu+YJUXvkTDmtpuPDKl0O9r9J6fp3XfOYzn3tracHuNTinpV
 0sS2uq2HEMDmfwPTzSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Hi Ian!

On 12/18/2026 6:47 PM, Jens Remus wrote:
> On 12/18/2026 12:07 AM, Ian Rogers wrote:
>> On Wed, Dec 16, 2026 at 9:46 PM Ian Rogers <irogers@google.com> wrote:
>>>
>>> Overview
>>> ========
>>>
>>> This RFC v6 series introduces Minimal DWARF Call Frame Information (CFI)
>>> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel for
>>> deferred user callchains (unwind_user / PERF_RECORD_CALLCHAIN_DEFERRED)
>>> across x86 (64-bit and 32-bit IA-32 compat), ARM64 (AArch64 and AArch32
>>> compat), RISC-V (RV64 and RV32 compat), and s390 (64-bit s390x).
>>
>> Hi Jens,
>>
>> (Trimming the Cc list to keep inbox noise down.)
>>
>> Sashiko finished reviewing v6 [1] with 0 Critical / 0 High findings. On
>> the patches I wrote there are a few small Low items I can fold into a
>> future revision (handling -EINTR in unwind_user_next(), adding
>> array_index_nospec() on the s390 FPR path in patch 12, and x32/i386
>> timespec/syscall portability in the selftest in patch 13).
>>
>> It also raised 4 questions on your patches 4 and 11 that I'd appreciate
>> your input on before touching them, especially on the s390 specifics:
>>
>> 1. Patch 4 (unwind_user_next_common() SP monotonicity check):
>>
>>    In kernel/unwind/user.c:
>>
>>        if (!signal && (state->ra_valid ? sp < state->sp : sp <= state->sp))
>>            return -EINVAL;
>>
>>    On architectures without a link register (e.g. x86),
>>    unwind_user_init_regs() sets state->regs_valid = true while leaving
>>    state->ra_valid = false. If a topmost frame has not changed SP
>>    (sp == state->sp) and recovers RA from a register via
>>    UNWIND_USER_REG_REGISTER (for example an epilogue that popped the
>>    return address into a scratch register with CFA = SP + 0), this check
>>    rejects the frame with -EINVAL.
> 
> My thought was that on architectures without a LR, the return address is
> always pushed on the stack, such as on x86 using CALL, so that SP at
> call site != SP at entry by definition.
> 
> In my former SFrame and .eh_frame series' I used state->topmost, which
> did not correctly reflect this and would not work for the frame after
> a signal frame, which may be a leaf function and therefore needs to
> support register rules on s390.
> 
>>    Since unwind_user_next_common() clears both state->ra_valid and
>>    state->regs_valid after one step, should we allow sp == state->sp
>>    when state->regs_valid is set (or specifically when state->regs_valid
>>    && frame->ra_rule == UNWIND_USER_REG_REGISTER), or is there a reason
>>    to keep strict sp > state->sp whenever !state->ra_valid?
> 
> Either if fine with me.
> 
>> 2. Patch 11 (per-frame get_user() on user .text in unwind_user_sigreturn()):
>>
>>    unwind_user_next() calls unwind_user_sigreturn() before CFI on every
>>    frame, so on s390 every aligned normal frame executes
>>    get_user(insn, (unsigned short __user *)state->ip) to check for
>>    svc [rt_]sigreturn / svc __NR_rt_sigreturn.
>>
>>    In setup_frame() / setup_rt_frame(), the kernel installs
>>    VDSO_SYMBOL(current, sigreturn) or VDSO_SYMBOL(current, rt_sigreturn)
>>    unless SA_RESTORER is set. How common are custom SA_RESTORER stubs on
>>    s390 in practice, and do they typically carry .eh_frame FDEs? Could
>>    unwind_user_sigreturn() match state->ip against the two VDSO_SYMBOL
>>    addresses first (avoiding get_user() on every normal frame), and
>>    defer svc opcode probing for non-vDSO SA_RESTORER stubs to only when
>>    CFI lookup fails?
> 
> Sure.
> 
> Glibc does not use SA_RESTORER by default (s390/kernel_sigaction.h).
> Musl does (src/signal/s390x/restore.s) without any DWARF CFI.
> Go does not.
> 
> My implementation only works for s390 vDSO __kernel_[rt_]sigreturn and
> Musl, as they both have that svc __NR_[rt_]sigreturn as first
> instruction.  Note that it fails if the topmost IP points after that svc
> (when interrupted in vDSO __kernel_[rt_]sigreturn or a provided
> sa_restorer).  It would not work for any user provided sa_restorer that
> has instructions before the svc.  It may need to check the 2-bytes prior
> to the IP for the svc __NR_[rt_]sigreturn as well...
> 
>> 3. Patch 11 (raw svc opcode matching before CFI after noreturn calls):
>>
>>    Related to (2): because unwind_user_sigreturn() inspects the 2 bytes
>>    at state->ip before CFI runs, for a non-topmost frame ending in a
>>    noreturn call (such as abort()), state->ip points immediately past
>>    the call instruction into whatever follows in .text (an adjacent stub
>>    or literal pool). If those 2 bytes happen to be 0x0a77 or 0x0aad,
>>    unwind_user_sigreturn() would misread the normal stack as a signal
>>    frame (or hit bad_sigframe and terminate the walk via state->done)
>>    before CFI can unwind state->ip - 1.
>>
>>    Splitting the vDSO address match (before CFI) from SA_RESTORER opcode
>>    probing (after CFI miss) would seem to avoid this for any caller with
>>    an FDE. Does that work on s390, or can non-vDSO SA_RESTORER stubs
>>    also have empty/unusable FDEs that require running before CFI?
> 
> IIUC that should work, if s390 vDSO __kernel_[rt_]sigreturn both get
> annotated with proper DWARF CFI as you suggest in (4)?
> 
>> 4. Patch 11 (empty vDSO sigreturn FDE at UNWIND_USER_MAX_SIGNALS):
>>
>>    In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall wraps
>>    __kernel_sigreturn and __kernel_rt_sigreturn with CFI_STARTPROC /
>>    CFI_ENDPROC without .cfi_signal_frame. When state->nr_signals
>>    reaches UNWIND_USER_MAX_SIGNALS, unwind_user_next() skips
>>    unwind_user_sigreturn() and falls through to unwind_user_next_cfi().
>>    If the context is at __kernel_sigreturn or __kernel_rt_sigreturn with
>>    state->ra_valid set, the empty vDSO FDE has row.signal == false, so
>>    unwind_user_next_common() bypasses the UNWIND_USER_MAX_SIGNALS check,
>>    accepts sp == state->sp, and steps using state->ra instead of
>>    stopping.
>>
>>    Would annotating __kernel_sigreturn / __kernel_rt_sigreturn with
>>    .cfi_signal_frame in vdso_user_wrapper.S be safe for existing s390
>>    userspace unwinders (libgcc / gdb), or would you prefer handling the
>>    UNWIND_USER_MAX_SIGNALS limit inside unwind_user_sigreturn() (setting
>>    state->done = true when it matches a sigreturn trampoline at the
>>    limit)?
> 
> I'll send a patch to add proper DWARF CFI to __kernel_[rt_]sigreturn.

In won't send a patch after all.  While implementing and testing it I
found that the s390 vDSO sigreturn trampolines can't be properly
described with DWARF CFI.

The problem:
The s390 ABI return address column is r14, which is also GPR 14.  A
signal frame has to describe both the interrupted PC (psw.addr) and the
live r14 (gprs[14]), and with RA = r14 only one fits.  If the interrupted
function hasn't saved r14, for example a leaf function or a prologue /
epilogue, the unwinder takes the PC as r14 and then repeats that PC.
The caller chain is lost.

The workaround:
It needs a dedicated RA column in the signal-frame CIE.  It has to be 32
or higher, because 0–31 are taken by GPRs and FPRs.  32 is what libgcc's
own signal-frame fallback uses (the ABI assigns it to cr0).  65 (PSW
address) doesn't work, because libgcc has DWARF_FRAME_REGISTERS = 34.

Why I don't think that is viable (from reading the source):
- elfutils sets frame_nregs = 32 for s390.  libdwfl can't use an RA
  column >= 32 (DWFL_E_INVALID_REGISTER).  It also doesn't fall back to
  its s390_unwind() sigtramp heuristic once it finds an FDE.  So eu-stack
  and perf --call-graph dwarf would regress, and it would need an
  elfutils change.
- libgcc only uses its s390 signal-frame fallback, which handles r14
  correctly, when no FDE covers RA − 1.  The current empty FDE starts at
  the function symbol, so I'd expect it never to cover RA − 1 and libgcc
  to fall back today.  An FDE that does cover RA − 1 bypasses that
  fallback, and it then has to be complete.  I'll check whether it would
  actually be better to drop the empty FDE for the signal trampolines.
- psw.addr is after the faulting instruction for SIGILL, SIGFPE and
  SIGTRAP.  libgcc therefore leaves signal_frame unset for those.  A
  static FDE can't switch between PC and PC - 1.
- arm64 commented out its vDSO sigreturn CFI (libgcc regressions when
  unwinding out of SIGCANCEL handlers; see the note in sigreturn.S).
  s390 libgcc, GDB and elfutils all already have signal-frame fallbacks.

On your question:
I would not annotate the existing trampolines with only .cfi_signal_frame.
I haven't tested it, but an FDE with the flag and no register rules
would mark the frame as a signal frame without telling the unwinder
where the registers are.  I'd rather leave the vDSO alone and handle the
limit in the generic code:  when unwind_user_sigreturn() matches a
sigreturn trampoline at UNWIND_USER_MAX_SIGNALS, set state->done = true.

> 
>>
>> No rush on this given the holidays — just wanted to capture these
>> clearly on the thread while they're fresh.
> 
> I try to send you my s390 improvements to your latest series' before I
> leave for the holidays.
> 
>>
>> Thanks,
>> Ian
>>
>> [1] https://sashiko.dev/#/patchset/20261217054630.1711222-1-irogers@google.com
Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

