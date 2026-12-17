Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548840;
	b=VJLzydFSHvO9Tq1sNzR1/fGuGaz4G2KhlfpMy6upjATRcTNF1bJAWZ+4cFpNHPsl6+es
	 OpE5xyvmtsU4Xqx/MBYjklQbTUZRs4UidrJ7pAygRz0NVOf6cfegWihRogO2sjUPGcEdi
	 IWDEI+yIWGuH/XB6WQr/0RqxVv07gNDI7LHGSSiYgxtfswyKUgkU85hWZH3hpKZsrZjJU
	 rkcp+zQFPT3/tA02kAmWGZv2Bz77PAQ0F1demQZtcXqmVQoQLwfFR1t/Rb3iXOZ/41/82
	 JNIdrymkLCA0zwNnLdia3yG/60ppOvx3Al4oEguBBkjHnCTxuch+rBYvcIi8eHgMQFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
	b=zdG04HFCINDXLfAf/Nhq0Nt82qP5VdX5fTQd6wTgm2BrSLVWNB0DmzurEsJ2rn8wCOPv
	 3wvenzwYMPp5ip5SKgSsdA/TimkQrqSqoK8u+pTeE/BMpBw7Bv3S75yjSOPA1HggPA3mj
	 +WP9P+ivFieYbh2FTBWwe4AiV4GSIz4ZUPGAIFYaVujwtBT5/ArL2RN8NtVesREiGEGzw
	 zHbydkqPS93kHltHNVTS+V+g+Om0FY7Un0Fg5UvqP/yWr2b09A9IcETxzBZS7Pv6t60bw
	 3sTLrAGkBnq0A+GMWt2oG74jbPmh5IEmJRZzRkzzaUqAkZ7qWKpAOJ0Yx6jbEUf02WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gvv/cfsK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209E7606A329
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 23:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gvv/cfsK
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5605ae666fcso96351cf.1
        for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 15:07:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548839; cv=none;
        d=google.com; s=arc-20260327;
        b=LTx8EDLkYUDqs0yZ9vTs0bj/vw1uplwv+86UieL5pjMHFJIQQKKTwsHC6dBqMJwjJH
         EQNW6ybaxbM5+BupWTQ6gR+kEGm+Wwp2CgH77aQQkTe8o7VERlvzwmDTJuBRnnMrXom8
         gE03btw/1n4MKKd6toLz85VRyrhKoDuRmJ3rUJ3xGjEaA14uBMyNX+GNVSZPUcPIR2tK
         16r+b98356XvhxKL4/V4ZTHzC4Kd5vxGebR1iVw7XiymfMHCe2nwAeShnuuj0ro5Ntl8
         2T74rfSKjdHSQeGOmhq1jFhOY7rHFw9reGs6BYVxKrK/NnQjarP5EATozt6M1Qnj/eVo
         HiHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        fh=W/3PzvmJ82qE8zbBkZiYxhgvTj3vIpyoKDlEdvYdNNk=;
        b=UusLUILGNkZIRB8rOM1ZleXZN32D9je4qtauLeWAz5QlmPQPudv9IVY4hyTs8rbEzT
         ZwRzpd7iT4yHQ5uiaHWQFb44CQHjo7vL9gaAhQXmxZYpiIFQLCeTQgdhTPsKxYnHZC9c
         7ikh2P0RHdLFhPrIGudKFqsR8sV8h7apaF1foKXRxqYXNOfYW/BvYOCFIZq0TCQqTaie
         KG4DAuHmoqtExdcMYpbE4bsJvUAMBuWN/UulCJGN7dhos5ufWYTLhWYOX1FJ7eVyA0wR
         oevLsA4QyPtEXG51HD89aoUQuQjLBw193SVBsM4PNLSMltLibzUGit6JqeY3DZo54XLE
         wqEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548839; x=1798153639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        b=gvv/cfsKW8xdmh5CEqos8sLehFoQuPZ71RWym0pxZgIvO8ws3h0Q+BTZ9esFfPv2EM
         spPyE/PgUxAOud7TsTddiDbCYtTwWPoROdENE8tlZwoiWUvntCiZw1aonXI8WReTHrt+
         jU+5hxU6znS26E6W95SUs/klmYFQAOyQ0AvitoB55Xy8UX3/LkvTEZ3QehRYD0c70jDR
         se7pEH1SSKkvia6IbU5QcDx6hPKrjfRbYdU1IDkfBrMCqnO5MuwK0nrxB9X/g1+DY3KB
         EXmUYYCaRDGtsdtQaagAiqA9MkmopcSBP2aUXnuBgFLrpHz35obvLOwLkKqik0BjEm7Z
         hsxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548839; x=1798153639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        b=Uj65vFb1BOaZzWjbO4+PhH9dYlfBeZIwT9XcmyFdYIGCyElmZ1oyn9VKMKwO8Z+6Od
         vx6wzt01VcVISyjFF1m4ak90OHJlv+sB7NiRbQYpn20fTJuIvOKXDTW5VtVXndo23mL7
         mY0OwT0TDC2XiDr2DEpq1U16UsmIu1/JZLVdyErFUpg73cvYBPpGOowWh+fJBlrj15SL
         6j/AKmlxxrtyx7R6rnA5bHMQVW8HcNBi8/ww/DmVXDWzASseL+ENs4m6WZLE65ySN/4l
         CwHTnYhLDSlUX2+xnmMSrGvJTuLJnQbb6h/4oYEupUz9ZPaE2Sr8oIKDBxus3hO3hx2j
         aLvw==
X-Forwarded-Encrypted: i=1; AL+hErEujhWoRSEb1LcLUCFC+ABqbGwmmxG+fHPOfnFXpiEHf2N4QM/Cs3wQTmjL73cFaKmPuhdow5ywlN23@vger.kernel.org
X-Gm-Message-State: AB4q+uHXpqhEJUEhxqnXQbyZDOrS4E4irvLNjGO6VgMn8KmxxiMop9Eh
	8Ff9EX0xz03OHoxoY3dAqOzdpoMaOyk/NRwtJfhFWJ5SOp/usjJdsSZrbP85X8iMAW/nH0gzgCK
	xeeW7bMUZecZBFAJvPh8hkabAa94hTn1oD9RaNehv
X-Gm-Gg: AZFdTZd3Ici3sd2DLaBAVjGuD1DfzOSknZJFWLeqPjRqNsslsFn3iHs0Tw1o2/wQ5WY
	bJD5uWia4Exad+iRzOsWnf+5PEYvzorvL4TF1NItOy74GsfCJzxE2vIY4ywMuNeUeitwixIRrgN
	yWie34r1IXRW+BUIwhIs17yNaEJR4NOOIeYt5yv8wuF1rfQLcbamuccNB0vYI50OwQYF/hCGOb8
	3h4ZfjuSzo0UYGXpCVyTvA8dcd6otaKv0UmFwQnOpi7jemZ9aRd7D8BwpmvC6+MX+PvFtJtUwhD
	hDNedcMqTk5khvOH4nid/1GPF/YSvCjm5Xtw7HLpFlrH6jg2rMhf/V3qls3OkJxNk4KuOD9Ayp7
	Z7zrmuidS1wRowaHXpwbe4DzWU13BvRgIK+/GTC5uffYAuYAUUNBOopuEsUn1kocuREN+vRBEYc
	gmrnQakIXi6dlN
X-Received: by 2002:a05:622a:8412:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5605c33329amr3480571cf.14.1797548838310; Thu, 17 Dec 2026
 15:07:18 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 15:07:06 -0800
X-Gm-Features: Aa3M54roji017RTykC5_gWwkMaVdgQl1i_pr0SU4f9G0b8TQ7JMBesF8tlmGX2o
Message-ID: <CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: jremus@linux.ibm.com
Cc: dylanbhatch@google.com, Steven Rostedt <rostedt@goodmis.org>, 
	Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>, linux-s390@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:46=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> Overview
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> This RFC v6 series introduces Minimal DWARF Call Frame Information (CFI)
> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel for
> deferred user callchains (unwind_user / PERF_RECORD_CALLCHAIN_DEFERRED)
> across x86 (64-bit and 32-bit IA-32 compat), ARM64 (AArch64 and AArch32
> compat), RISC-V (RV64 and RV32 compat), and s390 (64-bit s390x).

Hi Jens,

(Trimming the Cc list to keep inbox noise down.)

Sashiko finished reviewing v6 [1] with 0 Critical / 0 High findings. On
the patches I wrote there are a few small Low items I can fold into a
future revision (handling -EINTR in unwind_user_next(), adding
array_index_nospec() on the s390 FPR path in patch 12, and x32/i386
timespec/syscall portability in the selftest in patch 13).

It also raised 4 questions on your patches 4 and 11 that I'd appreciate
your input on before touching them, especially on the s390 specifics:

1. Patch 4 (unwind_user_next_common() SP monotonicity check):

   In kernel/unwind/user.c:

       if (!signal && (state->ra_valid ? sp < state->sp : sp <=3D state->sp=
))
           return -EINVAL;

   On architectures without a link register (e.g. x86),
   unwind_user_init_regs() sets state->regs_valid =3D true while leaving
   state->ra_valid =3D false. If a topmost frame has not changed SP
   (sp =3D=3D state->sp) and recovers RA from a register via
   UNWIND_USER_REG_REGISTER (for example an epilogue that popped the
   return address into a scratch register with CFA =3D SP + 0), this check
   rejects the frame with -EINVAL.

   Since unwind_user_next_common() clears both state->ra_valid and
   state->regs_valid after one step, should we allow sp =3D=3D state->sp
   when state->regs_valid is set (or specifically when state->regs_valid
   && frame->ra_rule =3D=3D UNWIND_USER_REG_REGISTER), or is there a reason
   to keep strict sp > state->sp whenever !state->ra_valid?

2. Patch 11 (per-frame get_user() on user .text in unwind_user_sigreturn())=
:

   unwind_user_next() calls unwind_user_sigreturn() before CFI on every
   frame, so on s390 every aligned normal frame executes
   get_user(insn, (unsigned short __user *)state->ip) to check for
   svc __NR_sigreturn / svc __NR_rt_sigreturn.

   In setup_frame() / setup_rt_frame(), the kernel installs
   VDSO_SYMBOL(current, sigreturn) or VDSO_SYMBOL(current, rt_sigreturn)
   unless SA_RESTORER is set. How common are custom SA_RESTORER stubs on
   s390 in practice, and do they typically carry .eh_frame FDEs? Could
   unwind_user_sigreturn() match state->ip against the two VDSO_SYMBOL
   addresses first (avoiding get_user() on every normal frame), and
   defer svc opcode probing for non-vDSO SA_RESTORER stubs to only when
   CFI lookup fails?

3. Patch 11 (raw svc opcode matching before CFI after noreturn calls):

   Related to (2): because unwind_user_sigreturn() inspects the 2 bytes
   at state->ip before CFI runs, for a non-topmost frame ending in a
   noreturn call (such as abort()), state->ip points immediately past
   the call instruction into whatever follows in .text (an adjacent stub
   or literal pool). If those 2 bytes happen to be 0x0a77 or 0x0aad,
   unwind_user_sigreturn() would misread the normal stack as a signal
   frame (or hit bad_sigframe and terminate the walk via state->done)
   before CFI can unwind state->ip - 1.

   Splitting the vDSO address match (before CFI) from SA_RESTORER opcode
   probing (after CFI miss) would seem to avoid this for any caller with
   an FDE. Does that work on s390, or can non-vDSO SA_RESTORER stubs
   also have empty/unusable FDEs that require running before CFI?

4. Patch 11 (empty vDSO sigreturn FDE at UNWIND_USER_MAX_SIGNALS):

   In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall wraps
   __kernel_sigreturn and __kernel_rt_sigreturn with CFI_STARTPROC /
   CFI_ENDPROC without .cfi_signal_frame. When state->nr_signals
   reaches UNWIND_USER_MAX_SIGNALS, unwind_user_next() skips
   unwind_user_sigreturn() and falls through to unwind_user_next_cfi().
   If the context is at __kernel_sigreturn or __kernel_rt_sigreturn with
   state->ra_valid set, the empty vDSO FDE has row.signal =3D=3D false, so
   unwind_user_next_common() bypasses the UNWIND_USER_MAX_SIGNALS check,
   accepts sp =3D=3D state->sp, and steps using state->ra instead of
   stopping.

   Would annotating __kernel_sigreturn / __kernel_rt_sigreturn with
   .cfi_signal_frame in vdso_user_wrapper.S be safe for existing s390
   userspace unwinders (libgcc / gdb), or would you prefer handling the
   UNWIND_USER_MAX_SIGNALS limit inside unwind_user_sigreturn() (setting
   state->done =3D true when it matches a sigreturn trampoline at the
   limit)?

No rush on this given the holidays =E2=80=94 just wanted to capture these
clearly on the thread while they're fresh.

Thanks,
Ian

[1] https://sashiko.dev/#/patchset/20261217054630.1711222-1-irogers@google.=
com
