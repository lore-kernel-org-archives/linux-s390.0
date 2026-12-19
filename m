Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797690403;
	b=4aOZC82SPqaS30fCbRmM0SfW4xSWaFiebuLYQxp7viktYONpfXEZPH/Y1NUl07hDmAdv
	 VYBxVW/ZwGmyUq0vEEpHYOexMV4c7MB99tOd9TmVk+tlj4xCYWHHuPSdv+3ZJg5qyjx+f
	 8vRbwcmgH1PmvFa/BhcJfEO8V37aRVeVzRNH7L1ZviuGk2loU38VkkonuoLhDI6a/UuL0
	 gOFxKunQlvwOEu4bTFhPTMm5GI+yCevISF2dyiwmzk6p7lyGz4H/l0tXLWaBWSMVk4X37
	 1jFTUomef96wsllcCfQUAkhJQTeGtIYGrQ1JL+IvImqMfp8yFbrFrq4nCXK3aVclEyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=3wP9wBkizPWneNb/LiXLgyqyTciPY6DWdnKIqq3ZrEii9lWiQbgHfe6cL/JGLcKRAMEx
	 NLKRjqYQyYCKlctEmyp8UxTZvs6d3Or4UhuFj40eJb4BIdZwSjRuVulLabY6I6oAipbM9
	 WTZ3dt4iiBgUZvHWnc3873ReEVtRjTa+fK+fd6NlNBNHkoAsta4f5ESL1eaqkYfHK2UYx
	 +omfzHapMKhfE61Z/vo8OGjgSr2QmzRbZUNau8t1mTg6fUTi5mCY7c2jvDx5lreFMoHoW
	 8Q5h2XL4Ght0KfoHt9GiOZ9ya+p6QcWEAP+GQy9FrZNQwfcydWDo20Diz8kYZzu7UbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61244606A337
	for <linux-s390@vger.kernel.org>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61244606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8665653f0b6so5115a34.1
        for <linux-s390@vger.kernel.org>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=j0WPrE3WubumRi1YUHMBpRU3VTe5WUo8BRaPHEbAPfNU61AZLCHM2coa9Lr4wQaVYC
         4JOThxaZzPSjVAqwXV+vPrh08bS0+CLEp0fmpi5ggt/JkW6FSf++HsMtV6rhwbslqV2z
         4qSLVGYdAETycsU7Dd/HWMxhNl0RjZOJHTCeaSb7d4qoCNH/ymi1i5cj/S0Md0RoXfVk
         TDDzZ8M01HGGW+6JEeCYsxaoEAi3W7xcUAz2MtcpPjzDH6etcS9aq2pMw+MPJjk/oRHs
         l0I3vw6SBd0htu1KrlFPMNFSxt0wKTWIKfT0gyGCKK3jCkNwMUHNjSwQQ6kkqb7KSwYK
         UNqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=zCNfPO3UFSQCvX2LcODVXAnvCBnaZ3M7O/IO1EtzWCg=;
        b=dNjOkUR4lhQPSB+n9hc3z2Y2RcfUr8jh2KJ0M8SHVLD44uxCru8P7UqWTFlKH9B4oO
         RpKA6/1Ml+nJhuW5E+PrVVTXM9HGuR3XreHaxxrJArOVbuAmKfTIJkorDMQK4G+OOMNY
         naADQbgo7PsaqwlV8ZmEMOjFDJ7tlatREsgfaPMg9Z9tXD+r9L6K+87z2rY+uiFFj3id
         o9NT7GgL0W1BT517gYG00JRpikl6apNfGWT+ixKd70lWdwQA6vgyDB3B/pG2F8i18eEf
         D8oGB6WofwdJGUgXXy0ze4faHDQTu80v/r8dBAUNyZvnqzvaxR6DOAyH3DJw3OXeY6EW
         Ebdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=EYyFw7wsx6OW+ziG5Zu7Np+ZiAGFZN7VkhczDxqD6hmeCf7kR6kvxOtBsZNxegqN0P
         aC0i747L+5pIIZTbHthAdThCvFQhElnpbqfpdozKGhGCzmvk5Ue58b+B0d7VYTp9x3My
         LoZfDjZ/vqGfO+V/2Qvr1glLl6E0s7yP7blK+70AP+BYhyKCx5kk7Sn+74EOr073nV7L
         cLujk9IkFRsUD/D4YJKP1cVnufHQtsuZMUeX7ALiH7ohx5Cvr//rH6CwBNzLmrpyn9cc
         C/fQQciYtNO7IxT+QZiX9/g69mKbETL6RgMnnRCJ2BJHVImbbIoAd1dvKVQmylU7BvA4
         vfyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=VeEOXjPUpeZT2IB/a1+FSuHXODbOg1jLoTgnqLGeEa4fA41NXg02vup7MDzUv257Kp
         fQ+ygtq1leb0jw2WGcFm0uVYQOtX9FiHAC9UP1jSW4x3yAbFyjbD03BuvA0AMFabpReA
         kBcsB+NrLntFUI+5mdRMReKfdu5BRsCODxc2yZ29kB2A2nsc88/ReW6e+OW/LJTnviZw
         gKqW/pIIcklerTz+VghJLXvSmKxPLrk8PD1ov5FnWkh5qN5m8K9HkkHxhuh70Q1YTcCE
         PHoJhf2gHRVF5oUFsuEr6VMe+5nsustnCBboVf2KkCaYogL/If3SBycjrTlD5KkqGnKp
         dhZA==
X-Forwarded-Encrypted: i=1; AL+hErHw227usPBXoR+7BtzB/oG3ikf9s43WHUsVHe4vyK6NpgJI8KXebBtVRly/lsyhJRF4UrD9HOLkTdaS@vger.kernel.org
X-Gm-Message-State: AB4q+uGEshiRo4Fd9dPtBz98r7GUyLs3yvlL34ugRspaAqn/kNLaaDDA
	OCVcdukMaghr8hlYxqtm/FQZsXLOMfDZy3GBIMLDPDr0ExZoDICsHMmIi0hEIV4cXYOWnY688p0
	ZmyEQehAMgRtt5rvAFa4C4Iwx+ntwLwY=
X-Gm-Gg: AZFdTZckLKj4r+fhLgpTCMc+82CXi2IYVEJBLz6r0YmqGqtjhdZ8k0swONUQGG69iSv
	uBvfc2JpvcA2TWHEpgCpP/apN+C9vT3P1Z6r9x0xL7CqYMedpVCJFz2SZl5eCXsps4Uw3zglMWP
	G96ExFEIl7fd3c9ZP+VJr7cE92+tyFe/KaamdF7fB1CBh9s5N6VxcP/xUUU/94yRLNdrQ1aM/0s
	lerkf/K+BSZ1suT9vSbp4W5HB3F0DQl3oaJGiO3HztwAB3ZIjM29ZtCC4mO98gur7zPnwWPHjqa
	B+HVfTSmMwfq148mIK6MeuSffDGBpiThrpLXPRywru2UV7Vk8eEQgDxzDb2+s8n83jMHh6Qap1H
	X1AotGeZTeY/thlhzZBx/LXVAZhlcAugpwtx8RIbu3cso8ZTyoITS7kOjlclS
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei
