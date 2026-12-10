Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=YXlHM9a/9LwDveDT/lWL1d6kwkZFyHKzwDjPJsNdL0/xVGqoN5/rYguC2EcnXtVR16oL
	 aW/9ZbwBihgQlbI0FZ7iyevqBVCT6oOYO/vJUXwIkpERIH95reXMn+bpYmu/47iSmHAaU
	 0f4Un8iq8127RLWj7UlzoQvmjRxZCVaWX5h1Hx6k/4w/lfP6SDkJOptTOz8D+hTCeAzQq
	 +bKuJz4Di4GzQIV80944R1Sqwl7Trfj9EjiK1wQ+2p+WNN+1ddQ560EsGNdk/0RBApqJq
	 4yWQ7bT8Fc4vq7ITZCyY2QFqyloV4Xo3k8tIxR0zjhcZVUOq0/K0QpKqk0jGhcTPrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=vVic5xCZ38XQBZUI9S+YuCijMc0RU2fbq0/PiEskFFzhOY/dSOPthTGqr9TDDKSz+BTv
	 lu1NyDgWipzDicqeRn7YuS52S0FdewEP5S7hiC2bQhwXyzkpQJBJjXTEcEg/RgxxgS5S3
	 WG1t5WC7c8eD3tkKUmnevYguXFfz5LhmfexlFTaiQYsiKLtDj+veN5I1lsZqT3dyAF8dl
	 3a9srtW9jgY3wF3qoBwf7NKhWg4IGAizkAJbLGZ9S1sDxC2DWPvNtHV8PdfFT0vX7nYDn
	 R5cJvEsW9N+z4tPDBceAoffPX+x3ixWMIKSVAJTCBo7eVLEcNUDzP25s3IgTEw8BX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AC7606A329
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AC7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67be1e468a8so1198139d50.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=G5NqTSSFvqx+hXOJyXs575WffMeVc5b8YoBGSg6zQDW8BNijqyFVWehig+qMG5nInq
         z1VVWEJRvBDID+NBnPQTybYWGtIpLYr2OTJjSj5MSy8YjvpYsrcz38sB7vqs56rDWXey
         nIN0bRJNWTGlB6nrO66ysQco3gzO0Trw+/e75zAdmaEV0nWV7t384oylaXJnuOg+Cjzj
         XtZat0ZZmnIWtbP+YG/Lbvx9MYHibTI0mydDKpVSMoNjW3YR8CetrMI3/2eR7bxZTu/K
         Sm2Vw6IAAVFu3ECsxPMNin8SA1tS6sLfqiJUOrYkTvpqpHv7eSPiQbtgV8Shg8/VyKcI
         fvfg==
X-Forwarded-Encrypted: i=1; AL+hErH5Qdl425PiseyJbxO1jf5mXFbJKDcvhgIeIvnfWJcYY4ltJVyCuM0b2ph+f78YbSjQInFg9fKNtQQG@vger.kernel.org
X-Gm-Message-State: APuU4Z+mvn6VpMppIS7XqZZEyE2Ox3LuX2nKLRj/mLk00jDwtq3uZy1F
	q661TM2khIKFK5VM3ZPE8Mtu9KlD4oiw+6MhIAj3TdqQ+b3vaYnkLyspZz+bPI8O9iA=
X-Gm-Gg: AZFdTZejqXaSzlDyagDAv7TJPpKPTehdnxthli5tgKnSjsdJa8Cy3YRulkPhccT+vSB
	ZACgOQBJ8tLW3zQIz10DutyOEfJink2+m7hQEc73rEKVENDdivL5So486gziOw+G2wTWgrSFfIM
	4fHeRFPiFxT3kzWxwADM3bFl1GdQdFRX1j87e6YKu4FJfJkj1Apdv68NFvV6nRVJy1BpMEZG6A8
	c59Rtz3AUROqftK2dZ72V54cEUzH/wbDauEm8GirFDhAgVClaKX6T8uTaIK/Q0+jox2dKRPlNlw
	hvFVC9eJoO0vA1HRhP3zXd6Qoe+WOlXpdOIpvwY/1u4qrx32IGmMVXZyQHQJPUUTAlpGM03qp3i
	OLak7x5Q8JxqCyb7ApWcfkE2XGBk2vljNApIl9wO2uWnDf4GTE3G6bwTF2VpUZ81fZ53ZGVjXYQ
	OFf95HtKCiucQKAMMLSx5iWOnjV87UcrjBdb3U33gnZPW32KPqa8NAgixjjCyCGzbbKtRMYCTlL
	AsrHOVSok+34I2VARX1tFgMrPDr5vn5etQ0L/GmSL6JLrUA+L+5oldeOU80DB0iMYY6DH2SmPEJ
	iuxYoT9yBF5xqAvzO6G1J0cV6L1uyUDYzpN/dXjYP1/77k5QJ2FUjjca3U/dO0Vt2C8f1RSAJUk
	HE3XyjRTb1pPkxMCno7dKZ9EW6bDnZXwxCBF37atVxaqIKR8vKOT1yZsnOAyAEfSda88iYyZq7i
	XhcBiX/CtRZxtPhR+Ke7ecCm7f1ZWu1aECgIe06lA/SM/RYJpBOhU50wjHrNSYU+zilcHuc3ctj
	PWVyTYgdAgqXsf5TutqOBE3yWZi3/l7OCAKxOSz
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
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
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
