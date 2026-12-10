Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=m8eXgIaxVA2zXNmS7mrZWxL1upj81EArOn6phWILrqsfgI7ad3tq6YT/fw1irzRsD9JB
	 KgZRaHKsQWRuAVH8kMu7g/RbCO/+3nP1K9AUDLcaNQc2GujFJObUM6zcpAS0xep36wz1Q
	 t9pu1rgfrlh477N+hk5r421k8i6Alq8Siupk7bebHhkD7t+h48RUhBkASRVkiK91e+p+O
	 2wStkKEo9lswPRqmUufZY0mlLiq9aD1LEMDp9yofnhw7wJ6GVs0cDjrAvpWpezkidhZkx
	 B1q8978ju3pHdr9vLWZIihckBoCSI+voTI4tCB4J3D1tSxIQYnu1TDrh87m9XxQrZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=hUXI+pRFWMUlydAWsoLTcnEIEnvY3UK080dRRQP8KvBYeOZNjU+8tDW4WY3oCs5PSgf3
	 Wp19Zh8R45FsMhj+ktQZ91wJz+8iqFpZfrPxz5eCBBqsdshmWQGCPj+vJ+SGIduBfU1XF
	 Ra3+28ol7UwrWgvtVckAiedt/eCJ/yp+xftEEpr7n0hSCc4qHHCFd8zzrPdNY0n71TCXW
	 dK8/qfuvM/r4zT4C3rsjCbOHukiZBVIuKVm3UGq2KqeonxYJCocllMlnLmGV6I/R5LpcN
	 KCZEPp+zPh6Fz1wYNV2g84FyhOanGGfD9ds0SLg+7cCexhqc9JnXTm1Ql/WxR5gmeBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2003606A334
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2003606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b2d14968c9so11988737b3.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=N2YLdsREf3UB5rUuOoec25xx+ru85YNI9/2X/pXx9Gw9xjRrgU7BQtjB8/n5j7EItL
         pTM2yy90PTRl0Mj1eCLJ5Fisa2WWf37clr4pAXLESwJBdIb6hsDnLCuLBVWPnqThjuoR
         51FL0qKBjallPiIfTfpWZ6fiP7YJ0IJsBT5UWbRUAxwUANSjzL11NokFeGuz4kISAAIp
         EikL3obXyfxmLwRC/jimHleAI2ACmIyOqD+bvzs9Ld63Xw2dWGDSQZFVw5pEoQapRowj
         hT7dHBGfv9x9pJDMADUuUznPo1KKcF1dfvXc0sQT+ynGYabqobKHPmuVegQpBQqFVCNo
         uIGg==
X-Forwarded-Encrypted: i=1; AL+hErFYJybuuUJ2PH2r018wrkKIOVdhYTtV86/lLTSEBYx9HelSRvb7zOsG+285+SWRcg8Ej4YJ0R+a2ZMI@vger.kernel.org
X-Gm-Message-State: APuU4Z/NsD1Ui98pjDF9RzBkor8jD4F1o4s+MltK4/EBxuXf0mg2imHl
	K+M4p4aONGHzkvwMzlRPLOY673Iu2d0cLxyJUjQk4nh8iThI0vp1zAOohI7Dvq4Y774=
X-Gm-Gg: AZFdTZe3wSRwonH2G01X3zwqjAS1389UAtitLGV5ghYjqt35mzlL9EAhKl2nDh9RjKa
	nhOGu/81fL0uZhwMNrcBUQovqVm5yqEW4PVdN5MH7lYM5gZx6Yj2B1euWwfHKkLwmWfc9Hj5biA
	QYN/sDHtBk0yqtI4IKBZ5dH0bTc1fObdfNWxwa5ABsQu+A7FPWmg4YKh56zXvnSybWsuF2FbBIz
	hwjuEqos5eyshLE3v+qZhj8DAJO2ZmXpb6LAcsPu870IlJ0V8YOHR1YmE3Te2N5MNyR5DHVzB/z
	+OfKzgACCTprD4ltOGeHLN+8eiBbciySMN2xNAcU9G3dhyxxb02mZ3u7jdHrRBwjwGDPqlMapKX
	mni31ICz3Hpy94ldzMRDSTFXpe1Nuyc1agBtzSFWx55zh0hsaMC/7XgsLtMisM7g7+FjXPMk2YS
	OIAXjtJG2wdVQtD836nxl1sVpDlW/DD2dEoA9gcLtKBPZM3UaMvChHzObjVGETyhSQZgCbmz5Lf
	h/R0yHwmwc+PJN2lJx/fxyiZn0ZVLQARIzWgEC/ztMwHU4WofR3JRlHMOUfPRDG6jDbFhtjnNA3
	9wVM9ya6ViSbdnG34wqhT4K7SZ30irGInnlQw2w34mBAM/Ly48E1FpOVCKxjn3GnuNTsHnjOhts
	hBqGpPXeEKubHjuELR/dRlaUyd25sBlZnsZpFrCw9mWJbTshsIg8if0adRrsAucZX490wGhlSFc
	Ujw3HGDSutA060R/t2r+w2Fa1NSJWWjCymYq/pGKVuOVwIQumpz+5klqz9c5Ij3KFLra/gOwvo0
	nXFTJI+op6/vsNh8XI=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
