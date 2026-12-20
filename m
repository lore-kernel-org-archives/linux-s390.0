Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=oGHqb3z4p/NIi5qxUL+DFEEufbdvm2tQexMc1U+eY0W0QjdGTkhBK4/UD8Cada/KkMi0
	 rd27quW3k+qFzk1+gXKeyGpMXFFCu3oBbwK1hBfSV8fekvK8nHHVLXpLYco/6TjDAiJ/Y
	 PFMIirtOElWSxMjej4Z0ugtr9asoLUxB7f6Sa9gs9e3r9KG4POc4xFQE0WTWEWfBRVyDy
	 hd1cokawTnmAqqW31dveTVL/dKCnM2E2UpT9QPm2hDDIOeIRZeyXGyWvd5orGpJHJXzUN
	 8NnvoDRG0vOg8nz79JQAQIu6Oe08W2dFdOUdOnP4/Sgkevua1SYcHdISCohFVTjkb8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=5H2w+VvP0/fKBRtCKnTntMuKkQnpLXRkUuGA/YH7pay84jOIOE/WofBWW8wyf1S5QMue
	 JpF9KEW9JmPtomvbDOfpesWzeBuIYj3fvnfAkvMYval2BQNqyAivfBQQ39JJW8Ipv5mF7
	 +BmrLsp0jtYXYl9yvIdytkMr9QicRO/mGfsYA7jlDsCBbZHH4tBQPAI4kEGQnaaQdvELb
	 +sOoY3wLcb7pXiwWMqvs2mZTM86Hm5zfLwINmLlVJAa5vFd/9zaljNPbgnMuHJagf3lmh
	 Qh+wvZhZqOZ+JphMGMAknWbXaCEreR7ZJZzP9GUTEgwX5vvC8MUj2YusoulDGcHIVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BDA606A68C
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BDA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1378863f8f.2
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=gPKh8hs8h/pDCuREp8S4FCotLGPtpD5xrlcDeKLqQNhR/i37SNOUyQBnj15HM2ntxN
         l9sZL7jbP7zDscUpJoqPf378NI6neqzKxOtfvEHQ1oC0d7cV4I2FlccUaNqVcyzcMOdP
         iQSIH9nhClnc2/3T9hdfoo+E+juSLo7kMuszxbOJgzlCPve8o+0urGTV7soiihmkiYWU
         9sou5963l15fC5X9dUvFy8C/b/QTaW0cUhfz4TluevTi36m4RCHWkeptQzsT3wY/pBeD
         1nWNaERi0BYAuMVBPl5PAlDfAU8EnwJKwyDfy1S3durjWVytNRO9uUZ5lNCalNslhkj7
         jCIA==
X-Forwarded-Encrypted: i=1; AL+hErExsZrHXhaCjoIzJVvv/49opxWGThHY+reFobsOqmXPwrX+R+fCtBLLt6VDF/dAath/qTQ3cs3wh9ti@vger.kernel.org
X-Gm-Message-State: AB4q+uFJZf+cjqUbpniaDMyuHAq2vpxELivG5kvqWZAeoy6XcYh1+87e
	yLmsNFhjvoQ53RnlhGKPyaC3Ks+wOmlvMapKuOKzsK8SqRDrm4BskKCsFwdWNpIMWpQ=
X-Gm-Gg: AZFdTZeAbR9yCqv/eX2sajiyajxudaOk9/vuPXtSV+sx4b7s9dnyDO/cgNlpSjW75r1
	rikA8Fb3l4HIcFRko4nRYqRdzUxXzeCHyKy06djXntqsH3hLWuIcjCsbqhqRo1rUZfNfHN45oa4
	myqjedtR6ekNh4N8/0n46oSd1rJEhRkavBYd755kUQubG2oeq2ffOqgmtx6Jxh6qn7VH54LG/dc
	/zZbYWLzy5XLeOCQnCPeXds4Ejp/gkxPFS+7VBulKy2dZQnpaNRwqie4T9E6y5+pOt4jGyY2xN7
	4NGOyVVyutsSDyCBdQvpmCZMBNnSh6ENSuUY4N9S5NBW2MwkoR/1GZ6pf9xB8MUAcJGeR7Qn4wL
	w3a2N/2jTRKSe3xOJ7E12QNsybgQMfeQcXliVYfD8PKdUOJdw0eOciQV+iMD2V/EkKN/6tzY1/G
	sVP4B7y+qIShuttzYsAXh7oz06VD+dv1gTVeLq6FCLSgHYP20k+0s+o8TqeUQ438PzXIhyn4WHh
	kIgt8tOQYBCw6EPVgSYcYXnJsc7LdlRn2zxmD6v5MRr9Ypv/GaUXfDyh+iZL4HCselDnp+iV2RY
	73C95IDPqT/wclI2MKNjihrvWgEkmROmrzkgGXXfPYFu+RjUoErBZdWOBcnrGeDkQ/oYUZ9Jdnc
	CkvpoLfX6YozxXpwoSKSwopC/4NVm71ojwrR2mW/7Y4LbbjiWTKSMvtnwZS+MdZ+pKXQdCbJYD5
	7/3AfYyVg5EFg6hRbxcZoTgiRypIRATHOyDjG/UAOvO9jXhebJ+sEauybz+C2b6RzMHngGxKDza
	6liWsycax7eDbhXZ7T4AmH51W8avVchrgCB4asR+Xc=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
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
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

