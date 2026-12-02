Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=RFnepb6IJuM5RFqIEu3nbJAue9C8Mhr+4CSW1DJ6pL+Ajbz7o4NUy1jNGCio6b/ekaIx
	 PQFtohlN4/JgEiejHZiEzQPtLUMxKxNXvN2dthLypZhtVtqxSrPzVl5xj7zI7vFACrKGd
	 hQh+VzqH5MsJKN+IWhaqRhphBGXHd7st632gEzBNqXQ4MYRDUPZWUmRRwgysUhwpolJZ0
	 y/pW0iFlz1YPItWeVOEYe6rrHarxYObrIZpP1PW/Ijr1ReI87PQy5y/TTFTVfE6SXOdqo
	 BmB97dE8/4UDpYKotaiHOM5GmCM/j2ar7gvLUuRyuKjtKCd5hCBag6BZsruqk0tpGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=jWzwtQXHUEsC5Kir+YIQhdyxgYkJKx5lHfotrg5SA86ZDPggiBbFdTgpRHnteZ19uG0q
	 KPBt7rL73qgy8Jky5PXH0qgHCxsyYdeiVs6G7C40Xhf648G4JQJDvK2Q/IH1jK5/9eKFW
	 cf1Z6JX+OPHaZpCCIgQlJeHMLKrRRnnLNndMJ4IoKM+q9z2sOFspoDpUkMQvR2+4NPsYY
	 re5CQFKq4XwexmN6wyPPbpGoNAPH0wGPZbvKhpjePy8aFhXIogJlSB4mq8A4eWV7mlDvd
	 ObP8jBw6GS5QWbIYKnc3NsLBW4y85BnlWTdQBbBdZYeZl+bJY6tEOwJkRZoDuKEcrOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96B8606A329
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be1e468a8so12130924d50.0
        for <linux-s390@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=uqXVVCXeYdCEgBhiMcvWC65LyfP73WP96ubzp7N7rEM9K6qtOV1ZxWV4BcQ4IBUJJP
         ly9a6hFlV0nEyMKG2bxLIk7UVfLDLj40Al7t+FFeAhI8Lm24q5vAH/27jV3KGzEhC60k
         wI02Q0S5Ypb1CCEZC+0v3JVymzCOL2KiEZhMWgHu8aOejKLmQdAImxLZ4+aQJBVqrlIL
         1Q6po0xP7a7gtMxp223FXW/kJwh+/69h2N2Zad+Pg360PKkge17FL0YVc6HasnVJACs3
         1uYaetXrTUdRpxFVWUlx7aDWpc/MZCLQgFfLE9o6q7LaHSGF7zRMK5B51WNqaq5i0H5H
         RS+Q==
X-Forwarded-Encrypted: i=1; AL+hErF9kXffgYHCJHuPf12oKy0Do12HmfLPy6Yv3vP7YcMV181zi+x42fjvxNaqBOvyE1jamaYHynfeQuWW@vger.kernel.org
X-Gm-Message-State: APuU4Z+1uxSolC6bk6C2GBN806jNTA0oVWjjkPmFsyhHXG+MMQrmgeGP
	Pn3PzEVjGBMgQKys5CS8umzWHiWSHuyNUsxDbUAMvodXBqupbgaTQ1sSQje1ZS3m45c=
X-Gm-Gg: AZFdTZd6VSNZ7Cpwh3hzp8dtEluij8Vcs9eU5TL1Rfdtd+Acd25Mt5YbA2PvQeWS4Xy
	XUAHkBCT9yGMKQ+vflqKRG9xhh4hiK9xdmXJkBYbpvgKVyNyc+ilHdRG5SdnEg0ChYTRgwmAhrs
	spKJqXY67sNPmVE58JAZc32jYj1NvjjWWI0w9eqMhh0HfJkFyuXEeAtijouhyaFYFr/pdXDJx9o
	uG92NDb555McbHPem5mMHYp8C/V5Pzw3RGoATfAW3mtPuxa2Z4hsb/LMiaXEY2TW1o4hWTkO5wP
	baKRp9BgDKrz2XtMdJOBPcYxyOI93B/udRsDFzNW4zAEDB9yX6TnmuDnigtQkF+oHJY6mTrNqVP
	eHEf/3lpHWoj1zgdXAH4kUMgonZ7M4eNoMMM4QvgLj29/2YqlMld8OInJECo7rwNGGu2wpH5KWs
	+ZVv9vFW/JKwD0AMsxuh7ioKcvTVvkq36TVl/RuY8J8P8rGqjSYt6yT93RvG5P7RhmIjBGsB71Q
	INCC6f7/DaintSlIVVIR80ys9cKYbRaNNhRkxhEbtAN5so1UgiEfxE12SzoKU6pkllKMCNOdn9L
	AJKql775fjjsgv+sj0HKcP3Cw/e9Zn0R8lZcB6piBG5I7zsjGePFHZiumVG2c1YVBrh+Q07M9Wo
	puwFAJiBw8yqa7lnLTsp+qHsJXJqCR0keQ1M+HjbuJFpQA0G6h7jJAMcmK1cM9xKCzckvm3zIzh
	fh8l2GCGAHBxFzDKwFKlKe+N0ouy/rN0WNTFctxXwXHgZTIIyQX/7NP/iVyBaI9mAypyP8da3/O
	DWXXMI7wjljo2N913xO8HE=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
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
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
