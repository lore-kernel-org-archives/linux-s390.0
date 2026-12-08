Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736352;
	b=UYGR9JhIXBfKJgXonA/lBWogWTWnZSbQjNymQuZxoHPl3Fpzrs9qKjfpPCtAo0H4xLMq
	 tcrKG4eW0rkZLmjKZYXNRjJhaV+mgM+OUMC49uEsvh5mWDnAXAuqMRjZw87N9Wh/T2hK8
	 3ZIeNbEPwi6CPWSeMH4QC/R/0rIf/cbIrNEbZBlCawv9CsoR9fR188DAQvAsLuc9SE3a4
	 /1HA9apDipdFDo+C+BC32h1kPt1MG2TQvIA9oxGMQMrcHRjv1Y+M3Z5J1Xi30gPR1KUhh
	 FICX5qBxd27b+yAhas+pwULqFMrxHKppQ2Uqy1KlQLfFxfdbP8cLUlfMe4Lvq8YeFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736352;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=JqzOsZ2lXR79uayOq/9pCuDsfCnH05DwUJ6IH8tEook=;
	b=sn2MQBJcABbMBBr3WsNmcF8kvwfpRm8K6TkalmaVwcdMa5Q3OVgl7aup1IohVo/qJzWc
	 erczCTiZOqp4EgIbXseouBTgHYh/9ddXrMVRA4W1G9BVIVYLpgcvjeIHavqHAVGfqurzh
	 xvXkbmtqEpmAmRdUt6p0RQsyU8VdlxNV5rJQQKCLz2kPcYfAowPyRNjT4Nc6oLRrZq9mH
	 1zu4iZI+QubJy7cTmNEHcbMHfbEwfrRwC8p/DHgW/pbR4ySXxdlEQz4zFU68wYYlXArRJ
	 qGGuScp9mCPe1jSUFgdFhWBiZ5G+5fF/NoFPsCPwZ3TyEp4RWPUWm5qfPoak2/ToLbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GM1mu3HA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DF5606A335
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 13:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DF5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GM1mu3HA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796736351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JqzOsZ2lXR79uayOq/9pCuDsfCnH05DwUJ6IH8tEook=;
	b=GM1mu3HAFGC+/k4A/+C1IBuukGlVyCopODiaqJkH6vom17Fq4D7sOuQ5+WkakgXtTxUM8I
	yLGULUb+1l0mF4k56vJJngdk32jacOfWlOFW2eVUrorlOywNszGh0dQ1+eLhjV1XUhcBt5
	qSDsrIezxgsnR9kvf6q8jJmt96kZJW4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-558-_808b5XrN7moLhMHHyxJ2g-1; Tue,
 8 Dec 2026 13:25:45 +0000
X-MC-Unique: _808b5XrN7moLhMHHyxJ2g-1
X-Mimecast-MFC-AGG-ID: _808b5XrN7moLhMHHyxJ2g_1796736344
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C9B601877EEA;
	Tue,  8 Dec 2026 13:25:43 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 28A7318088BF;
	Tue,  8 Dec 2026 13:25:27 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Tue,  8 Dec 2026 14:25:43 +0100 (CET)
Date: Tue, 8 Dec 2026 14:25:26 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Down <chris@chrisdown.name>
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
	Shuah Khan <shuah@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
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
In-Reply-To: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/07, Chris Down wrote:
>
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.

Well, lets remove the 2nd WARN_ON() then? Rather than add a
not-immediately-clear VMA_SEALED_BIT check.

Oleg.

--- x/arch/x86/kernel/uprobes.c
+++ x/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
		return PTR_ERR(tramp);
	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
	return ret;
 }


