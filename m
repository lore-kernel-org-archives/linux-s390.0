Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787645;
	b=VFBzTmnR6KR9YPhLMIIovpotJj0j+e2gZerEcFYYjUDhXktpGDGAxfjfug/DsQOuh/6y
	 FPdZx4j3w+i5l8k9BUjw2r6Hk/MdpbIdhv9TL97llNygfU09ABWbWryxQ/r6VoJTeodjS
	 rX/WYULnFe/4Ssl3tlqZpWF8hvgU46S7ZdK2AFHLkgkAlhipxUpzR/nZfktIm/nJ80Kim
	 7WpJybivgICe/mNgfNWlygKOrAjy9ktXHfWmUQrGLKptLwtTlgjBoz5Jb13rkjnMQgkKB
	 2oWlZmdBmMhEJU34aQGmQPINjLMXpeLTYDJO1CrxIlsi47c+l6Az1gpFiNUpdNv4y/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=ygSuihTflP7FPaeoW51HDtvXybK/8EsLFF3Z9pkB8bILm20u6UFoHG1QIJ7A6hgrsEYr
	 Flwy0aspr7xKbes95gXrvSMnBCnt7RKjhY+aG6bm8A4HjGHeQCY2hNZ7vNkp7Sdm2HTbz
	 u4hAX+yV1Mai0vkgqh1+l7RPiPdVTLuny5nsLbXuPZDHSjGrg5Oits4iz+yQhu2YAfGmC
	 INhmLFQypAy0h58cDlHrBaQuunL1hyrADpJBMUWA4937lQDK9mQ/8ElfACQgnUxe83umb
	 YkCjZG86YMigw+yYkQdX43+Va+xG46X6QgaeQZUSBdoF3mUBu9KhJXbPLyg/Re9jgcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F017606A683
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 17:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F017606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd81927addso27443615e9.2
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=HRixpeG5ptoy4V9/5JHLPg5M3Hq9X9qF+CsuPmo6G7/94Pz5UXjUwFLRAHs+MPTdZb
         9T3TY5jmBTh3uaSkEc8Ttd7v+yaS8SNHKR3GFectAp0+PNirpw1ha1aFEiJ1Bfq7cz0I
         2HE5A5X/o2MPFPKcHLiD3jdWlB4pEgorzDXB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=IQnnxjupGKw0ZHSZ4pExq7A3BLdp9XUdW1sdC644S2iNRCfg6fqyfOXBN1hVQfIXNg
         +rQGRvuP6SbBE1edtdSZL7HR5371N039E+w7bA9QAIWZ1ILyQjhAjLWbWguzHiV1t/fX
         t6Xvu5tT5zuQLBpkG/VZdD5KcqOXTLhzBKxqr2MnaiIEcZOU4Txz3j4TbLyf1jJLYgMk
         +9L0bK60u2+m5Uq32KJBtFQp4NkjithFK0N9JLa2ki8G2ZXqd66uV0lTP4qOhpeMyAqW
         LCKeQahIHmjm06YXAyIy0Z4LCgv75t4nDyO1COW0TAH2GGTdD7+crIrfMOlvgKjA5NEz
         RbQw==
X-Forwarded-Encrypted: i=1; AL+hErHu2hQxYQPZtf8F8KtwpKMTh5o9GZBVwH2AjuVjvHO5U/Oj0Ml9FY+lD0xPM6nKmQfQI8mVubGIZ7tg@vger.kernel.org
X-Gm-Message-State: AB4q+uHkB72UPbt0Fwi08l8xd90WSWpQt8grjsz0+VFhqiRoea1Cdi0P
	7ZxwlmEf8ez11zWCHMvQWmnh4sXWxeUiz+ABvak+lbWvjwCh0q3cAObex3G2aWwM+ow=
X-Gm-Gg: AZFdTZdaFexSxHb4monNL4hUBfKx5mQcbY+36txNC/oYywcBCXeCnL9A86xY+kzFSOl
	FYmmI0k9LAITCXZjgUVYhOOiBmE94SfWUuEyooimcocAyWKCCA9HLgONXHhv45PqRPfEO65e2HA
	bbueWbQW3IfusJ6LxLdGZdk341aJGzxa9rQ0MX1SDUVfi15cz6ZHjoKPoKJ/yhNzLH8gNx4RgsJ
	5LatXpk9HY0eidaLlBspK+6hQz5XGb/lSAl0ZRLdpWV6J/Zwz2dAgWtAOA1SfvQ69avOcvzD2ME
	+pNaHQC6yozYaYRRM1OGWZRyZ6JkGNqtM2pvejtcyjLq7Rr5HT4Wd47w0AeYm0w9ygdTBU/i9Lz
	JOGHWaf+AjERdyxC2b/s1nO4vHn3pyZAgfB24jRPhkvmlTknK/nfj0NxFX7z9UXK5xdHQGO8KwF
	ZNbtrObh/mIeW7QUEv/XM57NF8V8oVvjKm5O+NZJxaEuos6eKkPYpQxX0v6Dqfhy7d0gHeytGNT
	tGC4934aO9CKBvoyuljDl1C/GFkI1QOw7da4ksI7tQrD0iGOuVnwfyADhyybL12VZcuz7XSsHa3
	J0t51crjS/iArv9Y4Y79EcOyCiF54HQw0IxQwNkhmq0iPi3cqKCUHbXkYUHKwqr3h2DoXjz35fY
	YyT/lyiWK3Y66LfZhOlEqOw0BWA9qYnXju+a/TfDvtrPciiLqhc+i7LOk7ssFji34fVT2zviLGy
	MkK2dEWMoOG6FJ4/t+aG/VTuzpxcEZGZMWOnFLtwtxXRaDVTxGbyJOnHA0dP0LWYhlPqpMPA8h2
	0sbifERl+TPbaNk1qkygt0s1HydpCdleSo1xml5uG4=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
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
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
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

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

