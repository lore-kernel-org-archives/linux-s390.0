Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866319;
	b=5RFvj+pehj1eqVqIUnFi+eCcRnAlN7QNKrW9OTtQyBF+jdI2uQFrwZRT1jvhSp+ONkLC
	 gnsRYN5BwVRSUkH8t/APdPEJS2TA4y8K7W5NrIBjP+by1llp3D+Z4izF9+LnEIAm7OW91
	 f8gJhG9+eCdxs/OYT8+CXFRjWRrMpo/31HpgZO4hnLli6nipdrK/a8Mhls26SLbW8J8y3
	 TxfbqBWQXdPY1PukDOx9EYcJMT5HUNYTgynMynCcx/ihJ+Hn+nVmo0Mwj5aELwgx609TJ
	 W2CaSXTbL2DI4v7Ltt/+ZFHfjMBg4nK9HKwUILh108I9wa3NqxaeaNo0nTOaKhs8Wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866319;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Nb5P6mnFiSlOoXAgthtyAWfmnIbtG5ZRxMWcqQdV+24=;
	b=aHW/rTxq9v7260eArD82BLKEnfcaVpmJF8iyNGyas39xMpR4empuY5yhxd4XHYs5AoiC
	 2JEnBSbnZ3kBFzcgFQVJrU5Zu2MDqYt6CFW9VXGU8amnjBtJw2RTxKPLih72YRSWKyoOc
	 zeTrXp+fpDsyoLqH8kWxkudjNG61GovkcrBbeOYFXyv+XFUEsJcpuS3wzgyLeUrtLWpvd
	 uhE9jBZsq1ejrrfXQYVdWxpzozzkTjAMx1udjekzvZgHCcGMWCZu6qYDpI1iuHrEEnEyD
	 4prX4Sxg26BOIbLrgtBUsSHxhCMvUijEz0H9nXMS7Ljse+whJ8xuIaVuqbJUj/Wqphw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Bgulh838;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15F9606A31D;
	Thu, 10 Dec 2026 01:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Bgulh838
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EB634405E4;
	Thu, 10 Dec 2026 01:31:56 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 81AB72000E;
	Thu, 10 Dec 2026 01:31:35 +0000 (UTC)
Date: Wed, 9 Dec 2026 20:31:33 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton
 <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David
 Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann
 Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin
 <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah
 Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Jiri Olsa
 <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui
 <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261209203133.6942f991@robin>
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5aipm8fuga4nxc6hdhfrxayddbmqye8c
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 81AB72000E
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX184IY4GhLUSDPM5QHMm48l4OhiLZwQCN5I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Nb5P6mnFiSlOoXAgthtyAWfmnIbtG5ZRxMWcqQdV+24=; b=Bgulh838hqou/DsUL5cl+j/cuYhTMvRSmD40Ncak+AxO6UmKPjTRfvberURUmbfuOAMYJw09lPyGBvVqC1kN3KNokh4w84l4mX6AEOVN9NwUDzYciThH6B5ieF5aS7HAHFXuIKhHiJmNBH/MHdmcJkC+pgWcpp+ScYzvPO3kbJk=
X-HE-Tag: 1796866295-462864
X-HE-Meta: U2FsdGVkX19Z9Hdot4MHCz+MYJc7Eq1WpN5zXuL5J4UyFxR8MDFnjw+JB+5Dgz6C9AlizPKQck1Z2B6o0zSZFExgLtz0pivS1KOhgbCMkFWEQE4XZexJGa28aPNBg/LTYkiYihOOi1p7z/H9T+JXJg5U++98zv4D+pSHGqL3IHLxscGWNRI9fchEehrgvXH+OsAl1FmvX2+oNIXq/Xm4g82uF9OhizaPqPc3uBY1TxA/VEqy+rfvcF1QuNdLpUuS8CEgwD6CQxPiuXGVMPzWIJDMuCbQxzNp5T2W7hmC1udrHvdXdjIw7nZiSdGSyYxA

On Wed, 9 Dec 2026 16:46:20 -0800
Borislav Petkov <bp@alien8.de> wrote:

> Once upon a time, patches used to disappear into the void without comment,
> but the development process works more smoothly than that now.  You should
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum of
> 						     ^^^^^^^^^^^^^^^^^^^^^
> 
> one week before resubmitting or pinging reviewers - possibly longer during
> ^^^^^^^^
> 
> busy times like merge windows.

I swear with the age of AI and Sashiko reviews, the new policy is wait
for a minimum of one hour before resubmitting. But there's no more
"pinging reviewers" as you just need to wait a few minutes for the next
Sashiko review! After it comes in, you just submit the next series to
get the next update from Sashiko. :-p

When I was training for nationals in karate competition for doing kata,
my Sensei would make it a point to only correct 3 things in my
performance. After I fixed them, he would give me another 3 things to
fix. I feel like Sashiko is doing exactly that. It gives you 3 things
to correct and after you fixed them, it will give you another 3 things
to correct, even though they could have been corrected from the first
version!

-- Steve
