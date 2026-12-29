Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567339;
	b=b0VLWfWdwkWoXPqQXyz3ACqzSNk7jNLNh4dxO6w1AhXE4bbkGTxCQVme8ukvCqpPQc5l
	 9iUU7go5JBQGYj84XK3AFTj/NuUxGC85WCYEnnBmKJ5az6+AjZhcMJQdo4/soo0AmA1nH
	 /5ic5g5aKW48UQn/mCbMqqinfl06env0yCnVZQ8ykgG2CeAO3JV9GC/Vd/fA5XynEmHI+
	 o4M55uIvc7bP1bRwf9JKvV/vKaYhbCfgQiOGO9G/iYOIic77njHviySAxAIzsCN7wYjkp
	 XZ9+qhsEgtk9Lkp8B3jZpWk/ZnOs9bTFkUYUODlPrfjkvXK9l2Ix7ReqcIpHs3K/Bag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567339;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Gs+Mv0W1/VBmmC0k0dPqMruYA/BV/rWJZx54W0iN+Ec=;
	b=DmZ1S8by7FmMUzFBOhzG3Ki/xq5pQ4FeAVs3ScsGDOojUmCq9rcarO23Qo6BzRkcMSEV
	 KynHGKXO1wqm7eVavOUL3xpaIMRTO5jkwac9djByQSHhuFjuI2GZMWlkUvwjYY4F8NOJm
	 qRulA79LC7bzEkjEfRQ3qp7a+CqZvUT1rCQLgiwhU1BEz7qQZDZfpepDv8rRm6v6sq9Kh
	 y3vXtKNSNgbnhhfb1gkXo0NEZ+iyCXZfmPPW7gfh3afZak7LQ+6vYPkPTZsKOe8SAzktH
	 z5XKCMPk/Y3L7OFg4SGTZn1hdeCgReQYJiaM6H7R+CeTllT1S5wksyFSea71nGdRaWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nvAB1Z1u;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAC8606A335;
	Tue, 29 Dec 2026 18:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAC8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nvAB1Z1u
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B9B5D40727;
	Tue, 29 Dec 2026 18:02:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id 754D520027;
	Tue, 29 Dec 2026 18:02:08 +0000 (UTC)
Date: Tue, 29 Dec 2026 13:02:06 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Jens Remus <jremus@linux.ibm.com>
Cc: Ian Rogers <irogers@google.com>, Heiko Carstens <hca@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, dylanbhatch@google.com, Linux Trace
 Kernel <linux-trace-kernel@vger.kernel.org>, linux-s390@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, Ulrich Weigand
 <ulrich.weigand@de.ibm.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261229130206.68d5a4de@gandalf.local.home>
In-Reply-To: <9642bdca-179c-4617-81da-77d8412fedbb@linux.ibm.com>
References: <20261217054630.1711222-1-irogers@google.com>
	<CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
	<13a1da0c-8545-499f-8695-1dbd9e17729d@linux.ibm.com>
	<9642bdca-179c-4617-81da-77d8412fedbb@linux.ibm.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Queue-Id: 754D520027
X-Stat-Signature: 6w4mh3n1f5yysic1ep8p68yne7hy813o
X-Rspamd-Server: rspamout07
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+N9tH/h3xLt/Us/sa3zCD7yxOJA54nhHk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Gs+Mv0W1/VBmmC0k0dPqMruYA/BV/rWJZx54W0iN+Ec=; b=nvAB1Z1uwkPwpx+eXqt4yzs94KmRQCMXb7yP9u1c+5h5tsYhtxq+adUVqiMo5nISTlxtkmZ13x6ZL6ZKhkHSci5WgdrgxKoNhE1BJthIaGE8HHiD9NY+3ESbdKhEzkXKxHUR3Bx5zOxUDuKHqYLZGU9Oeoixwt1fVqjx82XUzFA=
X-HE-Tag: 1798567328-613093
X-HE-Meta: U2FsdGVkX1+iiVR5AerqRXXh8lOlFkAXflsBhmxlgR107BymPgJHGUCPit7L9J7Pqf2oLrT/tpvCv82fOXJHaz/jeEhrpsdJROz4ssOCekimtV5PMtwH12cN0if0s+CuAofUE1IN3XTmuJJvLr63q+u4V8jDq2MbmmMCo3VUutCjuhuBmPNKGFIW/2RdB9/BYVHQmg1iukKedVdvvbnqFAhh3lA4EamWwdfBoEziE+UDng+UqCOmpKDR+Ae7R3WpRvQ5D2hvHoTtCs46vsh0ASp4afVcfjMq4H2hCCyld2nPvfGAxyWoTuDGx2UjLZMQF9+nWyf7y8tIWnciOFXo71EBtgUjZm57

On Mon, 21 Dec 2026 18:02:55 +0100
Jens Remus <jremus@linux.ibm.com> wrote:

> I would not annotate the existing trampolines with only .cfi_signal_frame.
> I haven't tested it, but an FDE with the flag and no register rules
> would mark the frame as a signal frame without telling the unwinder
> where the registers are.  I'd rather leave the vDSO alone and handle the
> limit in the generic code:  when unwind_user_sigreturn() matches a
> sigreturn trampoline at UNWIND_USER_MAX_SIGNALS, set state->done = true.

Since VDSO is created by the kernel and the kernel would know that the user
space task address happens to be in the VDSO area, couldn't you just make a
separate table to use when the unwind enters the VDSO area? It doesn't need
to be covered by the eh_frame.

Is there a way to have another look up for s390 for VDSO area to figure out
where the return address is?

-- Steve
