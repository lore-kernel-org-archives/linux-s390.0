Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616045;
	b=pQGLW9KBlZGrZCIoJ1Nto98U3Y92aHYmy4ZxjCy3nTrEUjg1c4UPXq3husW2juLOLVFW
	 OltD80JHjhocsa23mYIz3PNlvwcl6qUDR50zmpDm+sIMPxzv3kNPKpOfQS7wWISFGQVg3
	 akZxKcAIEAzX4UvsDyHJc53Gn8P/4KsMfzSYCf4ltYtK2cdUymBNJ3pnj+Tr39dfqYAoX
	 NbYfLWzynHhHM+GQ6qziBzC/t7LZbQGfZ3PqU3J6gzZ6n9HiXMQx5OgwWcdKzrDcV6O7N
	 XsNKN/qPRMQ76mR10rW8flczxlCvuB5LhclwNDDHsqMVjuMutyQtolDvsQ36NkCQb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DiduCxZYpeztfPNg31DkckXbT/PwIrUhMu5TjM2dSCM=;
	b=Wdj/IEMpVimFoaSI74fj7KoTFPbxz+smXquBfE3O+0w7/B+0ZHnmYfbW9pm+HVQdXvl1
	 9aZzc4TVY6+aCOo+XJt4wTa6ppU/qdho7dgJOgq9REUU+Q/C2wUgdG+uIIPiWKY+/cd+P
	 VNjG41TP0OvQg2mptJBcxZodrDrA/9ZlLNFzKfNVqE6dIHq1ELxjR4DXkEmaCpeLF+7Io
	 e/NC1K99c2e5P/TSP+AxU+Fll/PTErLzmlbx2Brym1r+chSvpoufCQcHfq/q3NE/APK7k
	 jXaeNk+/Re1ilO0JRQz+FIp30S/dltKMzlYwgMwZ30kNjqcVqxsEfuRKpquMzyaURkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WahNfX5T;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F359606A32D;
	Fri, 18 Dec 2026 17:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F359606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WahNfX5T
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG0AHT1730466;
	Fri, 18 Dec 2026 17:47:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=DiduCx
	ZYpeztfPNg31DkckXbT/PwIrUhMu5TjM2dSCM=; b=WahNfX5Tzb3vB/4puKha+g
	cld/3WiPQJWqZ1sSalIF/u6l6kH5rKyt3mDt34Ck/XPN2a4byU1hsah8CwJeNBk9
	gia41ZF+nsUd2Zmj084zMr65rgAVOfLLiKefbBy+tyqAkL6MXPpwyfO+v0q/VCSY
	WSa6YtA5AE0fPuFa7kQ1AcaJy41Wgznpu1CRChtSvs0dF4yTtV8NK1HDSb5BXdRb
	LQvgt6zbC9oCSheKlcU0z1fisRI5JAsunX3NWyjJ+IE+DWQyIEwIcIHIX0hAvjNW
	YEUMasIv+wEA4Y4F7lACfzBubX7g2eOw33Hgb2ERbcIiszP6llTxRL3RoD8FKf5Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwt246-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:47:21 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG4JNh3163853;
	Fri, 18 Dec 2026 17:47:20 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxqx2ee-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:47:20 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIHlJHm24904438
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 17:47:20 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C798958058;
	Fri, 18 Dec 2026 17:47:19 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 638045805B;
	Fri, 18 Dec 2026 17:47:18 +0000 (GMT)
Received: from [9.111.192.146] (unknown [9.111.192.146])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 17:47:18 +0000 (GMT)
Message-ID: <13a1da0c-8545-499f-8695-1dbd9e17729d@linux.ibm.com>
Date: Fri, 18 Dec 2026 18:47:17 +0100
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
To: Ian Rogers <irogers@google.com>
Cc: dylanbhatch@google.com, Steven Rostedt <rostedt@goodmis.org>,
        Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>,
        linux-s390@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
References: <20261217054630.1711222-1-irogers@google.com>
 <CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b2571a9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=1XWaLZrsAAAA:8 a=VnNF1IyMAAAA:8 a=0_PuwOLv5sBNRk9MJFwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: Oug-lcnoq-2rTTCICoWe4YilDUSiPmhR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX+8scOUuQ6o6X
 u2Mu8C5913dgYd/EceIRnvq9uJQjz2+LStJeUvID8t/Kq2mrZdTmUN6xn9QMDzPSi6zaaC/OEV5
 51htyUZOsNbup23tr5t2N7RaZ/qone0=
X-Proofpoint-GUID: WBohQm0UnQ8Bc2QcYafRxr6u8p1DnS4y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX/azajhvCuWix
 EVTMuOBJ27To6pRyI1oKst9yb71CW5avbfcBztag153bHgIlWzSBZ7uKCUJWF0xIK5VxQ0wFxb3
 5iQy2pubvf8s9echtV5TyNCgjtcu5wDE2UvFCbd2eScFPM1XWcn31YLQn9YV0hRBXZef/IckwNB
 pmV1Ct6IV+12hzzNfa6LdBP2mceJ4LnyGLHRKB8zsVR/hR8pXvMj7dc3FZj1sjw8Y3UCi5Zeb6K
 8MGYc8Ltr/fXTBH4Y2VC8OvBws4ZFlWXqttzLEsnqXBR9VbuPdUKnGae11jtaa7WGy64jcZnLJq
 jfVBXNvy4uLkQ6QR8kn8MXFED8OKjqCixkJWkppVkQwsjmG9XKgtnHXPWQ74XAa6326XnRIr25r
 3NhIhdOP5bReqk9Qg12BtnqRqU44rATj0602RUX55S/ljhKAMje3sfnPCkjHBrgXu3vgDIR6545
 u2ZKIuMv7pjL+U/812g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180069

Hi Ian!

On 12/18/2026 12:07 AM, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 9:46 PM Ian Rogers <irogers@google.com> wrote:
>>
>> Overview
>> ========
>>
>> This RFC v6 series introduces Minimal DWARF Call Frame Information (CFI)
>> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel for
>> deferred user callchains (unwind_user / PERF_RECORD_CALLCHAIN_DEFERRED)
>> across x86 (64-bit and 32-bit IA-32 compat), ARM64 (AArch64 and AArch32
>> compat), RISC-V (RV64 and RV32 compat), and s390 (64-bit s390x).
> 
> Hi Jens,
> 
> (Trimming the Cc list to keep inbox noise down.)
> 
> Sashiko finished reviewing v6 [1] with 0 Critical / 0 High findings. On
> the patches I wrote there are a few small Low items I can fold into a
> future revision (handling -EINTR in unwind_user_next(), adding
> array_index_nospec() on the s390 FPR path in patch 12, and x32/i386
> timespec/syscall portability in the selftest in patch 13).
> 
> It also raised 4 questions on your patches 4 and 11 that I'd appreciate
> your input on before touching them, especially on the s390 specifics:
> 
> 1. Patch 4 (unwind_user_next_common() SP monotonicity check):
> 
>    In kernel/unwind/user.c:
> 
>        if (!signal && (state->ra_valid ? sp < state->sp : sp <= state->sp))
>            return -EINVAL;
> 
>    On architectures without a link register (e.g. x86),
>    unwind_user_init_regs() sets state->regs_valid = true while leaving
>    state->ra_valid = false. If a topmost frame has not changed SP
>    (sp == state->sp) and recovers RA from a register via
>    UNWIND_USER_REG_REGISTER (for example an epilogue that popped the
>    return address into a scratch register with CFA = SP + 0), this check
>    rejects the frame with -EINVAL.

My thought was that on architectures without a LR, the return address is
always pushed on the stack, such as on x86 using CALL, so that SP at
call site != SP at entry by definition.

In my former SFrame and .eh_frame series' I used state->topmost, which
did not correctly reflect this and would not work for the frame after
a signal frame, which may be a leaf function and therefore needs to
support register rules on s390.

>    Since unwind_user_next_common() clears both state->ra_valid and
>    state->regs_valid after one step, should we allow sp == state->sp
>    when state->regs_valid is set (or specifically when state->regs_valid
>    && frame->ra_rule == UNWIND_USER_REG_REGISTER), or is there a reason
>    to keep strict sp > state->sp whenever !state->ra_valid?

Either if fine with me.

> 2. Patch 11 (per-frame get_user() on user .text in unwind_user_sigreturn()):
> 
>    unwind_user_next() calls unwind_user_sigreturn() before CFI on every
>    frame, so on s390 every aligned normal frame executes
>    get_user(insn, (unsigned short __user *)state->ip) to check for
>    svc [rt_]sigreturn / svc __NR_rt_sigreturn.
> 
>    In setup_frame() / setup_rt_frame(), the kernel installs
>    VDSO_SYMBOL(current, sigreturn) or VDSO_SYMBOL(current, rt_sigreturn)
>    unless SA_RESTORER is set. How common are custom SA_RESTORER stubs on
>    s390 in practice, and do they typically carry .eh_frame FDEs? Could
>    unwind_user_sigreturn() match state->ip against the two VDSO_SYMBOL
>    addresses first (avoiding get_user() on every normal frame), and
>    defer svc opcode probing for non-vDSO SA_RESTORER stubs to only when
>    CFI lookup fails?

Sure.

Glibc does not use SA_RESTORER by default (s390/kernel_sigaction.h).
Musl does (src/signal/s390x/restore.s) without any DWARF CFI.
Go does not.

My implementation only works for s390 vDSO __kernel_[rt_]sigreturn and
Musl, as they both have that svc __NR_[rt_]sigreturn as first
instruction.  Note that it fails if the topmost IP points after that svc
(when interrupted in vDSO __kernel_[rt_]sigreturn or a provided
sa_restorer).  It would not work for any user provided sa_restorer that
has instructions before the svc.  It may need to check the 2-bytes prior
to the IP for the svc __NR_[rt_]sigreturn as well...

> 3. Patch 11 (raw svc opcode matching before CFI after noreturn calls):
> 
>    Related to (2): because unwind_user_sigreturn() inspects the 2 bytes
>    at state->ip before CFI runs, for a non-topmost frame ending in a
>    noreturn call (such as abort()), state->ip points immediately past
>    the call instruction into whatever follows in .text (an adjacent stub
>    or literal pool). If those 2 bytes happen to be 0x0a77 or 0x0aad,
>    unwind_user_sigreturn() would misread the normal stack as a signal
>    frame (or hit bad_sigframe and terminate the walk via state->done)
>    before CFI can unwind state->ip - 1.
> 
>    Splitting the vDSO address match (before CFI) from SA_RESTORER opcode
>    probing (after CFI miss) would seem to avoid this for any caller with
>    an FDE. Does that work on s390, or can non-vDSO SA_RESTORER stubs
>    also have empty/unusable FDEs that require running before CFI?

IIUC that should work, if s390 vDSO __kernel_[rt_]sigreturn both get
annotated with proper DWARF CFI as you suggest in (4)?

> 4. Patch 11 (empty vDSO sigreturn FDE at UNWIND_USER_MAX_SIGNALS):
> 
>    In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall wraps
>    __kernel_sigreturn and __kernel_rt_sigreturn with CFI_STARTPROC /
>    CFI_ENDPROC without .cfi_signal_frame. When state->nr_signals
>    reaches UNWIND_USER_MAX_SIGNALS, unwind_user_next() skips
>    unwind_user_sigreturn() and falls through to unwind_user_next_cfi().
>    If the context is at __kernel_sigreturn or __kernel_rt_sigreturn with
>    state->ra_valid set, the empty vDSO FDE has row.signal == false, so
>    unwind_user_next_common() bypasses the UNWIND_USER_MAX_SIGNALS check,
>    accepts sp == state->sp, and steps using state->ra instead of
>    stopping.
> 
>    Would annotating __kernel_sigreturn / __kernel_rt_sigreturn with
>    .cfi_signal_frame in vdso_user_wrapper.S be safe for existing s390
>    userspace unwinders (libgcc / gdb), or would you prefer handling the
>    UNWIND_USER_MAX_SIGNALS limit inside unwind_user_sigreturn() (setting
>    state->done = true when it matches a sigreturn trampoline at the
>    limit)?

I'll send a patch to add proper DWARF CFI to __kernel_[rt_]sigreturn.

> 
> No rush on this given the holidays — just wanted to capture these
> clearly on the thread while they're fresh.

I try to send you my s390 improvements to your latest series' before I
leave for the holidays.

> 
> Thanks,
> Ian
> 
> [1] https://sashiko.dev/#/patchset/20261217054630.1711222-1-irogers@google.com

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

