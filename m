Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787642;
	b=kG9JZntYBoD+YYuqBcPDbGaTN6rWPksd+ErTvJcPRBWEYHgzp6c8VHoE1fyhH/eW7zIb
	 KAwvXiHL6IHJlIgFylma6hG3/QJY2jwWKreZCKMtBnG3SfEeAV5jIhCxzzEAtGRfYLK5H
	 /cNpFj/VvrrWTCbbHEnEu8f5rDP/7EOHr2DzMDXsb2ySby0ALGYHun3DDsLE/BsjFogqT
	 zhfv75weUQ0f92V+DebhhmkFmQ+XoErCudH+kBpE6W9MnnuehvQID+dEpASeZ0j7caw/Q
	 sN+adwiAU5SZD6gnoTa/Ae0yXbNz6+PLgjmScxVhE8OHDzqEqCoZADai5cqYzEpXOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
	b=rjhgDY9PPFbWwJZTkk2BA4dI7jTg+SltPf+fQG2ZS8qzPdWTefv3PlT7JZ74FCHALCEz
	 RaHGHv/T+Xqx+k6mbs9DIVZk2JRe1myGLQhOSro4jVcX3IXhRi8o8/llBsuv9/1Yyxm0/
	 InT0Plcv/5Ar97xztrPTgCOjW0tAI9jZDo6If2nYZcztPihGVxJww/unuoCANG+zCXMJK
	 C1GEJLDPUyqOXaZsvG2bkrul1YS4Wlzx3F/tXQW9vyK9pOdSTyb7iDouPdhJHkCMCS2LM
	 y7uLnkXj2YzfSQwfY0fHo1gb4BASbhuklhYeV3PjQxgL7GXhsLyv4q4MOoKQxezQP5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C4GWYFX0;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96CE606A332
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 17:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C4GWYFX0
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efb90d8790so231395f8f.0
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 09:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787640; x=1798392440; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=C4GWYFX098bMixDfScFk1O5CTwQmV1YA6w0FW4bwMy0aeM9f+WMU594gHiN/rbEOQE
         OAaGVFl9fbYaLhhUlD00u0Ye6HzhBCxY5gOAQQMXwkkPLWausgM7NqauVpTd+/Yc+kc8
         DlNQwneQj06KMi9Vr9BaO0Rh1tCPFtobtLePc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787640; x=1798392440;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=WE90DVucRXCjQdnLLzxLscxi9khgPDrdpkpkm9p77LO6FmK2pzg91kAP+ArsF7vZDC
         E69uky3DS5yj8MWhaV136ARFz+7NZH8ANHz8EQ7GIu8e7cYnVDTtfevMEBEjXwOoKf3W
         mgLq25f5YpTNr+D2NdwXdML76sU/lzT06/2F3Cz2g8StqpJRg3yamQRE6IsqIF4zZUb/
         YWWWSIA1T30jG7ISw2jBZhOqULj26tj3JoQJMGYIQYxUeSRrWX57wkS81KgB+OA++QhY
         DrFdE+dIFk+jkeKqpiZ7WTI/vGsgXsy6i4Kb2iIl3nH3+yLKI3eaaq4kndEli+jZz6Og
         iguQ==
X-Forwarded-Encrypted: i=1; AL+hErEwXLAzsga4ci6Z6nc5XgIXw2ZuTmJoha4eHXcbEzArom25lhThxru1hZW+FN0QKuf5M6bkhExxrNaP@vger.kernel.org
X-Gm-Message-State: AB4q+uEubVMy63XvxJ6jSAR3SFkf7s/KTXP/MgsWvBeL0fJ3oJPsW29W
	DkXCrq1rWr/0sFCwY5DKk8i1fSEFavJAuueJ0J6j5qByt8QVzBM8hcP7WPF4Mt/ZccI=
X-Gm-Gg: AZFdTZcru7jXHWWxTD+KFJdgtdIT7IhRhWGg1U/lyNSrSl6jLpJW5SjGPCXnow8VuR3
	ISXFHfHkE4YONN3yo4Qgoz/Xeukn+qu26Xj28dBkS9BG6NaOsjYZbLUGT9Ry3PhTDjKdCqyQk/l
	18xaf3j8asgifinaeX91i9dpk4VZKbknsqSnuUtMwdzpcd+tn/4oi16BgvonHQEGDdLu1Q/Uut3
	LRDJeFnwHAXAN+7S/DyVEqD6hADre6ZGK2TLCswrKlkKBxs6tt3NcNZcugdTYfaYfnDbslBIq2A
	Ie8Bj8hlTCH87vJ61ZYYkdv/y89E/dqQv9DlCsTZHIxEIjUaOiAdymwLLzXxlkgHGg7jJycRU2N
	ymBppOv+igGnUKh2fUlRvS2jfwN4slnQIFRbDSsiCfoxBCPh0eXj2hfZuptKio9Fmpvra8auFyq
	o/w5WtowO4Z/iVxUcyhjsLO7bZPsvOFFl9V1CpGaa9C2zqMK/VLQS9ffSgp5bMC0jJkMKsJ2mC/
	4FWUyCXk6IJ1wUQFLzuJu4ily/JIWV/9X44e6iSa8KaoXTBFoyXTWdJUmxjTb+PfOoLuA5O1q/2
	OuvFE15QhVJZbRlzOQHEAIKq9ey9sjK52EcfBiuoQ5cRJDxg2ogCDDgpwW9PGbmxrfBq9wSyyfW
	fU/p47aCV+FrOV3crJqkj47wW/0c1wnqrv27PkU0/m5YHUUHLxS2rtn10FOlhiYmZzgYOgL1ud4
	z+t9ovOAkEwxpBQ6orqVbtfvUd3ZfWOUFQ/7xc9UqX/ykvwwnKBz8bBkOaCciWlIvW3dw04zhvF
	sSXPxSoR1taSwe5m+oVQI70fMrZX/aUumC7ObUS6yg=
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr8126712f8f.17.1797787640282;
        Sun, 20 Dec 2026 09:27:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm12109754f8f.9.2026.12.20.09.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:19 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at boot
Message-ID: <cover.1797787473.git.chris@chrisdown.name>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v5:

- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig as part of this series... again
  :-) (Lorenzo)
- Keep the !CHECKPOINT_RESTORE dependency, since without it a failed
  ARCH_MAP_VDSO_* on x86 could leave sealed mappings behind (Lorenzo)
- Stop listing CRIU in the documentation of the parameter, since a kernel
  with CHECKPOINT_RESTORE still can't have sealing built in
- Make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST (Lorenzo)
- Leave uprobe trampolines unsealed with a new no_seal in struct
  vm_special_mapping, since the kernel unmaps them itself if it fails to
  optimise the probe, and drop the uprobes patch as a result (Lorenzo,
  Jiri)

v4:

- Drop the warning on unmapping the uprobe trampoline instead of checking
  whether it's sealed (Oleg, Jiri)

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v4: https://lore.kernel.org/r/cover.1796862702.git.chris@chrisdown.name
v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (5):
  mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
  mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 .../admin-guide/kernel-parameters.txt         |  7 +++++
 Documentation/userspace-api/mseal.rst         |  3 ++-
 arch/arm64/kernel/vdso.c                      |  9 +++----
 arch/loongarch/kernel/vdso.c                  |  3 +--
 arch/riscv/kernel/vdso.c                      |  2 +-
 arch/s390/kernel/vdso.c                       |  2 +-
 arch/x86/entry/vdso/vma.c                     |  5 ++--
 arch/x86/kernel/uprobes.c                     |  1 +
 include/linux/mm.h                            |  6 -----
 include/linux/mm_types.h                      |  2 ++
 init/Kconfig                                  |  6 +++--
 kernel/events/uprobes.c                       |  2 +-
 lib/vdso/datastore.c                          |  2 +-
 mm/Kconfig                                    | 27 +++++++++++++++++++
 mm/mmap.c                                     |  2 +-
 mm/mseal.c                                    | 12 +++++++++
 mm/vma.c                                      |  4 ++-
 mm/vma.h                                      | 10 ++++++-
 security/Kconfig                              | 21 ---------------
 19 files changed, 78 insertions(+), 48 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

