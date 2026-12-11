Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954110;
	b=pEdah/vgBowprP30ZcHi+3znsaUd9IIsRNbmv3ne6mvwG1uAJcURDt0FzcadmH/j99Zw
	 yrVI1YZV2Jw5IwyB0K5kaED5/PEkAPyjrdg585p4PUUB3yAxAXGuC/vh/eOOOvZMtaixy
	 pjQFnqGOpTqTrik7VCT3n17tqUpiflIeiJUgP8YjCGszGU7zi3+qoh/O5C0zBOUM1zTyY
	 Bxx410xJKW1Fid6bRYfVDEaNNAXUT1nmdxod25lkNKe1t7cAHZl2s0jCywtuZFYBcbaCc
	 g2ExKC1UPTwhJPW4leg+Hb2wThyEcjL05rXZMtmdMi327nwEkBCGlxwbMZO3Fbj1IbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
	b=ax0iPD5dkOdgC1FOUq1lbMgGArU1Og+gQQOqiDLWpJLNPTq5sk6v/kyM5gXztxhWuVpA
	 C7vn+lspHDYfBCZBmiSuIE39BeZmoq7+wkwMklb+/Z9sygHAILi7RlKC169u39IDA1Td+
	 9axHx/QMLKa0HI2HVsEWbWr1CcBKj1WwtPicAEIAEshi7lqxh/qzhXGAcaTveSxGXiqwy
	 CS1YBKAdKYqE6If9+kh+GDJympZNF3zI7OU2EbvmZwPEjmiehGUuNy2ONdEMZWqZN0Fvp
	 DRzV/RZHe0yA30R9V3Amc8ka/6okGiK/w9gFSJuu6w3rzL0NUzy3gs92tx4vVSnN3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOODiDzH;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222AB606A325
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 01:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222AB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOODiDzH
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949dcf80821so42132485a.0
        for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954109; x=1797558909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=yOODiDzHR79ZmlT6QbikbtXUST4xqMGF5oH4TRbO/3KkeYSCkigg/6CRB0i2T2ZrpG
         cSRHE0Kdt7Y7oJ5D9Yd2U4wrstOlw/V/uBAV9IuaX2GuWyiZpHPfxaF9CnaVEKtvKbUr
         SeBYlDyQ+jMNEPiGj3migbzAV3g/73RSTLniPUBEguqZQMXgOVhfVkz7Oy0HfaP2N4es
         zbG3cg03hY5zs9KBeBH2UGfrYwXzhcD2lemGF1KKD5tOUqsaB9JAUgTUwliXsKz0NRCJ
         zJ6kmuP2uyB8lOd5zQhc32s10i2SIMeQakK3mb55dS/lZgnj+JHK3Ks1yMp7RPXPq1OG
         GRzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954109; x=1797558909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=zGlp3Fa5Db2WO2STQnc2FFOSULPAXnBqSPtow/YJSXMPx0EkdqVTJjAbjHEUGQp/Iu
         INkLV5ql0bfQwTrQob/8Mbi2UbvdKlSLbgUJOZG8mFyXPZ2YlWnFDB5gD0zLeOZDbKXP
         9ANzSHB9B/YtRPsWiZYJV8JITdKkVjQj2EmsHnYpApzwnN6bpfLqHbgIlo+LUr3GL6Im
         Xuj1AYuFmfLxXxHisLJJ+rE/aANlkrmvWa+yAjpU2X2A+Ayj65pODlVkV/UhPJpL7db1
         vP5oDbJgVhpU8T/ZQygpOI8XgH9jbFHasuSmo3WBwtRnzuMV1NMGZ4HDFsG9iwzQcWsP
         FMHQ==
X-Forwarded-Encrypted: i=1; AL+hErFnAQ68fchdtrroRiRVNTs62o9I4ibNOxOF+sXHWfZxwdY8er78/fO3ITgynITewS9Bx13vTZ4rwheh@vger.kernel.org
X-Gm-Message-State: APuU4Z+JEoLGAyAniNNIcGZLq8bY3lMxApGpnR/1O9BWwGZ+l/saZa3S
	508EfzWKlecBafsfBtMntk7+/WVjFl74KKpslBiks5JMvemXuhMS1ddx
X-Gm-Gg: AZFdTZcZO3p371qv/liSN9W1MkFqHSLzuhue9RSd4oEOTNQ8spqqOmSOaG0hMNCxkHU
	4zz7JJw9vl4Sy6SI1EQ8jYGgLtVs7/WoOtXWd5abnq/sIqy5fmEAdW/OlMnhNldcJhnfwZmIv7Z
	vpYYlNIpkZr55W6vRjeGSEh1nT6VTnwC1Vnq6uHzuqA0UkRxscz1Rm2ghEpbKiiQyfxdidGp39d
	SSu0e46Rvz1rSe9KnXPJD5+bHiEdNjgebKUIsshx8EtqUwHqlFRNREIFzdTuYI7P7ptQVqjUAEu
	3k6thF9p45boYZVhJfHe96Mvhh1LePndls6WiVaMyfIk9WVJd+HLtZ3k14fmzj45K5RSEab72qC
	k0x+dRo3/J+BhFtczeN0pEpPG0qBCygcdp2StPh9JWcZs7r9M3sBoagqpknqcBE/wb1XrEM9ZHY
	MEjlM21cBABj+L0wDuFWEeKY3U5DTXdV9cN8wthIV0GVxtBauGfR7l2r2HJGeJD9OY/TCYMLmV8
	778xk16R/1Udcf4RwjZnURGTYZseyG9NAx8+B6z+1ErzoOFBG9pkyMOPVuBvhSCGMdrAfabjup3
	mK1y8C7Fe/4xBct54FQ2JInG/3zcRfGJeSqGE7Spq34DPNKVaDiLeM0DdXS/Ars9t1An7MGYvua
	beMIlAYNowKnoA4JPQWMv7sMDETvei5He/n39NaSF9B0T3pWyJAwx6HI=
X-Received: by 2002:a05:620a:7084:b0:947:90cc:f151 with SMTP id af79cd13be357-94ae6b0c64emr156422785a.7.1796954109158;
        Thu, 10 Dec 2026 17:55:09 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:08 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:00 -0800
Message-Id: <20261211015502.55084-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline before the node that holds the real address is
on current->rethooks.  A stack unwinder that runs in between, from an
interrupt or an NMI, finds the trampoline address but no node for it,
and the stack trace ends at the probed function.

The fix follows the order that Masami Hiramatsu asked for [1]: save the
real return address in the node, link the node with ordered stores, and
only then replace the return address.

  Patch 1 adds __llist_add_local() to llist.h.
  Patch 2 is the fix.  It moves the store of the trampoline address out
          of arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook, and links the
          node between the two calls.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
give the same results without and with the series.  A KASAN and lockdep
kernel with the series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.
riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
kprobes.o and the arch rethook.o compile to the same code with v3
there.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v3:
- Patch 1: the helper is renamed to __llist_add_local(), has a
  kernel-doc comment that states its rules, and returns bool like
  __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
- Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
- __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
  which the comment of the helper asks of a reader.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.

v2: https://lore.kernel.org/r/20261207195038.15302-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (2):
  llist: add __llist_add_local()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              | 22 ++++++++++++++++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 8 files changed, 61 insertions(+), 14 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

