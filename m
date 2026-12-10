Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862788;
	b=qkLhiE2MWfpwaj16RJq3IM1avpFaw2FRHcyC+Bfm6vCuc35v5ARCzMju+a5jT5OGadAX
	 tEkFLsbgsSIGEntCKbsfgFIzXNClN0k5vNpwruGTg0kVEGf8XzX9oCGEQR9SbpHgFPcE3
	 0FqEoud4AmNLfF+OYYdEkV5AIYHx1ImTvjdHPLjYovg4yNfuyMJkQTOwtMxnn9OrNQlJ2
	 44hT83kGAGL3oF5HZ4v16xUwZZdoqr9WqyW88dFWmh/ZCFYQdgCZ+9HkbFZV5tvIyG0Uh
	 IITtT7+SWyt5InXEeNS17CIflJdIv4+bUUg+UGjVhIcfcHDKPv25eqGAHpho19w3prg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
	b=y/KDJ1XoKhSmo2f0znJKsp/hyY2pulZkFseQG2fEv/TLOyG/Sx191kaM6rQkoN/FHXPa
	 3aq8cGwqYZ2AhbarcVwyXwEkWFCwR2F9ge5o4/MZbBOxDJjnGB+vX1ASR2qzpaMI1cXxP
	 PcURUbGE5o09tFrzs60o9gnQxRMbiUmqC3XDrc/5i4zawOVLyIKWhLw1E4KMrF0Dxedtc
	 ne1BagRj3rhIyqXCA7lXjMCpEW02awHPizxDQTu/kWNQjrgusMYeXsUQLxF3o34ek5vFl
	 9FodsLuycDc5ysZ/snaHxehzDCjWkeoolZS3gQZCw/ADpW9er+M2+yjH/AVwLmqvY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmKUim8I;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58139606A32D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58139606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmKUim8I
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db763cec7so1519379d50.1
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862787; x=1797467587; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=YmKUim8I+vm/UBGwsOQDtUXUypZT/EgzDIizTy+fLbU9RAOpsqYXaHXNX/Wfu8p6u4
         96J1bAryT6/qRKi5GPZeR96GzN1UOjM9ZX8RFNIa/h2WBAJ3gkd0f0r+2p28EMb2rsEw
         TYWYt+UGtwxEe7/+DkUjrFGcSak9XzillRgfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862787; x=1797467587;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=w19/5Tq8qyNNjJ1bMNY6ctEdFNHKjn4oP+yrzBlO/5/G37nh3uc9Fe6c1rxhF8he2r
         USddSwFicdYQhe/8QXIeKS2NszBa7zWDLYFsD1lFDXeQrcyVDzUfXFMt2IbA+M9aIIUk
         nsjz02Z6bAp/7csJV1gwVN445pFd0UmxY5OAXXa1sgws/83m1hbBFRYN++7vvoncmViC
         DU/iUDyoo2+LaqzaZ/o5/wgCcgnEey7bV8CJdU2Oq9VYDPZqluIQCuuUS90DPXWpbdmQ
         fLG50HPYaBfb1/xs5wfBatrtTY8qAb09xfIfk0qVF9Nu9HHwHzjuBQHAi71scju92GfB
         QCxg==
X-Forwarded-Encrypted: i=1; AL+hErG3hg0d1ZEkJlF0v5fKw3bEXB2DAAUmaBvxX1f6ktj967EbWdYpL/IqDwFOPRQioryayRWKAjKdtUqF@vger.kernel.org
X-Gm-Message-State: APuU4Z+HMBy0r3jrUNHqxZ3cKZiEncGxZ5LTq3NHzdpbfkI8g6zAImkO
	JmTyx1g3xm6o7VL3fQ8JZBC8jNqgz9HfBNF0xHSIPQ+oXcaDZwl9+ZrSNgL5JVqINaI=
X-Gm-Gg: AZFdTZfmHWFOAhlznYjHl/CQ68kbenHzVBkVmjnQ4lNYaVjvKj2xnn0aMdLN68eaU1f
	2Cotf3VkR72uuvvFFu0dVXTF74DjWEsj9f6C69HtT2HYluOtNV9yLW28S8L0IRetY5zLQ52Qduo
	5TDtNEcXQGRHZvLpspDo/4LYohN5j4YyvzCAtw/4H+yNu+q1t7JZhSePtl4dMzcWc4mi81YrdyK
	AswvWk5UPC8aM4W6ka4xDg151mbyhXKo8t5fy/wMEpXrEU1J9LxwrPdOIqR1iHKSt5CGt9BPQz8
	kpFLzJSZ57tIsoNwsQtrWxxkheeWq/FCRArwjV/GVMR6kT2Hi1CqQJ2YQR5w+og7jAOn3WRABoZ
	GRjzej24WraRUMsb26rEdtO8dVCivIffnkzfxmLsTRR5L9iQO8qhgSNpC8zFeRwj0jaUOrijtLs
	/CpUdElG0xpEnOey2aDngNMNmFaB+rxHne4EJE//6+H7pDduboA6TnoDPGzsI1TVBY8OTxCfMXf
	irn4CLhYKk23rLujbyz+I3dikyYsOWDFDr6RvZRtrFL58T3PI3AJaL6LG4/X80mvSkOpCPXocAn
	wzGXqyHeAxzGl/NArbuVCGTCHy/hnMukQB3NcMh8AGZKnMaiXShBFkfn8vvGQhAlAxWhyC/f72H
	0HBc1xM67Nq18VZqObgVat3iuOyoU4Y6ARBho0uDoQdEOOIcKoz8gE6lnfE+QKAlF6hzJtGCMEe
	QXWvc+KPVoxp9hKxMzE1JUnzB8FzcS5oHvXhrdp6L8XH4xGPloB0VdNZVCQAhhs9UW2xtP7RGMG
	RgpO5FIuGaYgtowG1w=
X-Received: by 2002:a05:690e:12c1:b0:67d:ac2c:4002 with SMTP id 956f58d0204a3-6802da8cbc1mr1610083d50.52.1796862787383;
        Wed, 09 Dec 2026 16:33:07 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm17441167b3.36.2026.12.09.16.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:06 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:04 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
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
 linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
In-Reply-To: <sashiko-outbox-257990@kernel.org>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
 <sashiko-outbox-257990@kernel.org>
Message-ID: <axnzQEhZXRQkQPEF@chrisdown.name>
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

sashiko-bot@kernel.org writes:
>As reported by Lorenzo Stoakes (ARM) on v1 [1], should
>config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Yes, that's still planned. It's left out of this version to keep the
series down to the core (as the v3 changelog says), and will follow
separately. The same goes for the identical comment on patch 4.

Cheers,
Chris
