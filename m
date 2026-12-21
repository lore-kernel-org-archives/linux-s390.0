Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882936;
	b=McqxNmg5SThQlChxsfW3oh3oJ3s8pDf7DOSKJ9mfudnEtCWwQVna1cQua1qt5H8FeUJf
	 EkejkPJz06MfmugxaLNzHCKIgHYwVo0nKu+HNhWhby17LlpaLGvrogygQaW/hFQ+VRQLv
	 DaHa+OZHNPnu/yG2KfFeHIrrRyCnYUXt+3LtszzbjefGT19Q/hDww3pQBHeXOYdZvk6U2
	 sZapQUj6DDyx8LgVqVzyYEZNs1rtsiyu2L4TpRyA+bAX9bw9Kcql8slx18f+08Abt3Cin
	 546p+fRG59PRBI/lQ2JHPeT0z81fcHtGe7owYtnAg9+l3GRsqfsYxbyNEmgcmiOLt+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
	b=uFh5vb/RZjRo4Sf5niMyvTukBU6RDnYHHnyBLXhyFbcdSZ/G/Q4Vkdv8h8I2BXx6X3HD
	 OJC4V+r8EdBuEroUWHzbB6ar+cyY8bv06slXGWF02BqJHHvKJ1cslMbGV/wNZ+XZmLeUH
	 NWJ8cxyN7kZChaeZE5mlvhQ7zhNcDzlaTQdzlQyQLExMCGw9Q8CfVWQxgdOvvn+73iilh
	 L6NbYf8L3zo3NmuOQwY1d9cfALL888VANDN1+uPqtVX17hl7lEp1sYbAyF9iZfcglPrmG
	 3L0Z7o94dRK5N5priUjTt+OELaP4MPZ3Xgt2t+exG1OP1XmZ4XUsEzIrQKatgwbb6Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WpCz5QBo;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF3F606A330
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 19:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF3F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WpCz5QBo
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso867325e9.2
        for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882934; x=1798487734; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=WpCz5QBoS2f9X7Q+JoUwNXjJvXkrXDE9BmuKn9VppbXOGy9oyIleEI64dOspFOxNP8
         vbGJgJc4AGA/Dqd3y+wp602pE8XHHlZVeQC/cBDggAYbIiWO0finpNaj51ce4sdp9exl
         VLtv1sAZvDx02fikWzfcKiv5QfLQ7AkTTMa8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882934; x=1798487734;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=BIsNa5iFNkgGfW22aYZaGV4oYnqLK+ibQz7NpFqoRX2SpJDVapHy4xsIspTnUc39dT
         aYJX+741W48GIBzFuY7LdKccx1N6WZSChY1oi6Rb1Y5k8sYh2y8dNJaWhfj/wFR4YaCx
         dP27tSll3wctvt6dK0udYS3EsgaAOYH6+hRvSCjpJnsRlb2Ct8fkZDMiUXQR0UBF3Id2
         THq8fWfLLzbhkrlRxiSF7raGXgqBG0HBoApX7GLwnDiCo1JYyjG2SWAXkz4qFLIJ11Wv
         ua0UxN3bwmvILdJSlgY0U7bwfQkkr4PBmiDEpJuMQm4S0wEVlxPyoD/fYTE2zM3ipZ3C
         WEjw==
X-Forwarded-Encrypted: i=1; AL+hErE48Id0MY64OF0fpFrzAULIioDzneV22TGkmgRjLBLhae7R/rtFgw5fPr+Gb/DzHhjBGsXkH2d3YeCw@vger.kernel.org
X-Gm-Message-State: AB4q+uFFtekpo2GoCztpc++BlF3jPdkLocMAw5CEtJo9GWkexMb7Pl13
	O1JzfEfga6kFrPMrr6f1n7+/PrrirtFejZygkO6IctcUaDx1qAYP95Hem1m4hj/PeKU=
X-Gm-Gg: AZFdTZc4zUhoqRcBWuOyANRMTkxvOABQ//qSv751emZkCKQHRqnJuS/4wop6bJQnfmR
	4DtVKm+eiFaB4ycsm8jdIBKwGxOP+QAvf7kBT+52CRf6kM7ovWRIsTIrCfcnT1jHOBj7lkb0yoV
	LolLnqDEd89xm3Y/kiQ8XjM0gytnRntQ215SqOkbj0CinbpmJPWeDE60X7cLdcGhGyiLMO/COJE
	qEx8+fOaMUnjwBNEf6IUrncfgcclY+s4yNDqDeznRYDaXlanwlbjMJpbfuchD99E5yXueBSxZtn
	kereaWJYllOTrId1SB2GG9ihThUXMou+DoxWZV0lAXi/W+7zUUPaSrqPTuTgOrtGKptdM0g8AbB
	BzElTY3DHROt6fe286R8gBDghyZNpFFOW1YMTcGzsdJ+nosJRu7wpSfYf1BgjiD8p+0bgtUKxQu
	hjSAlFZFDt+XsSkIIXD5V2LhvLVwCI8z2+uxnX9Y+7n+Q5n3F1QlGzNxQ9p059nLdJ1LC3j6Tks
	VTLGwZdi4cMu1yni8Q9ZeH5LzhGgleYeue5KJMF4mFHtDJLqzo0kbgKvGVllcYbtriSlCIicujx
	6EreH0ZK9mo/22uhugJvy+luwwzAhyyPhyb/cdXgPY0M9RBFqzezy4zXc6kOMIuYjsrBEFmf9sF
	WyEDhTcxoMbvXNY3iJu/Lt9QauqBvN9E/x/3soI//dtsTEGUYJG4oDeKPZJh5xDKU89qG8DZ6Qg
	btg0y/KNyveJYolcS3bpmR3VDnAcKwwiL+oAl3zREzJgbNwL7ezpoS1NgEcOMgbMDuraRdOti07
	DY+8cS9vQ==
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr107000935e9.3.1797882933769;
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm219896215e9.15.2026.12.21.11.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Date: Mon, 21 Dec 2026 19:55:28 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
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
	linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-s390@vger.kernel.org, kernel-team@meta.com,
	Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <aymEMILQVNwoKht0@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
 <sashiko-outbox-282073@kernel.org>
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
In-Reply-To: <sashiko-outbox-282073@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
>dead at runtime, this violates the mk_vma_flags() bounds contract and can
>trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Right, it's dead code on 32-bit, and neither GCC nor clang warns about it
on i386 even with -Warray-bounds forced on. Still, mm.h is clear that a
bit the bitmap can't hold shouldn't go to mk_vma_flags() at all, so when I
resend I'll add a VMA_SEALED mask next to VM_SEALED and use that instead.
