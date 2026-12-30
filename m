Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661320;
	b=UHDCG2AB84VhrhS4MSmhP+8ZBLJswPSYHYKXW6AsIl8opA5Mzwg3gvsyYksnFM5kl9P/
	 EOowhegI1aOsTM6x/DhvPJi8nHvTg2TvHEOHCx8ayvjhmZKoQcLZV19TlWJ4+VVncEnxw
	 tBHVWXwdhLFyp1nD5ofiFL4G9XUWnINEfr3X7fQkhJAWiRh3nJB8qsjD8J36YXvsJzora
	 Cd4pt4Hd/WQMQjRaJTkWDCAHh6spS+91ylVDW6gQ6i7jHtHXe1ZhdKu6YiYa3MGagl8VT
	 WhT5V6q9mNB5zN/HW6azS0KK0Achx2/PGTeckQd0VAPO0LrOODWusg2ETmEXTUDo07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661320;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=W+m7mkmYJE60Jd+phzR60gLrqwq9kuXX7KV3bNi5dS4=;
	b=ZMJRK2DDyLxvH8ACRfgcqxPkjTRFiCziraXSVDj8SxXJWYeNaVmklN/4i60+bMpH+rF4
	 D7GGMfRbLOb/W4wb2GMw10anjtUpqUHVnPxmL1AAe8kuJSlpq9l385EoWUR7imrgFj0VM
	 cNNSFjeh9AP6XmfuLAboW5GL/7vgzkZv68Yxng8p/mVSYd98E+TG057+Hb3J3MXTsV6Gx
	 Wg4tCejuIE0EGgKpoy7VUQBbkKaBCNi18dtZQVDQxUd8lAHTmx6unKO86UNFym3mhW8UO
	 cc1dQmYLlIr0fgkEDS5BAY8a8DUAu/rIYu83pFZJUMvtOWTkqiwCI6Db5L5KhAF2Igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WZ6gwcgX;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AB1606A683;
	Wed, 30 Dec 2026 20:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AB1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WZ6gwcgX
Received: from omf01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BB062120196;
	Wed, 30 Dec 2026 20:08:31 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf01.hostedemail.com (Postfix) with ESMTPA id 5342660011;
	Wed, 30 Dec 2026 20:08:28 +0000 (UTC)
Date: Wed, 30 Dec 2026 15:08:27 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Ian Rogers" <irogers@google.com>,
 linux-trace-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-perf-users@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>,
 "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Christian Borntraeger"
 <borntraeger@linux.ibm.com>
Subject: Re: [RFC PATCH v6 03/15] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
Message-ID: <20261230150827.142ceb25@gandalf.local.home>
In-Reply-To: <sashiko-outbox-274587@kernel.org>
References: <20261217054630.1711222-1-irogers@google.com>
	<20261217054630.1711222-4-irogers@google.com>
	<sashiko-outbox-274587@kernel.org>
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
X-Stat-Signature: j98zpfi8mqa3rkk3osspefuu3iu8zh5q
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 5342660011
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18W/3N7t+clg1XZSsvBBUoUBaLzdCQp9Q4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=W+m7mkmYJE60Jd+phzR60gLrqwq9kuXX7KV3bNi5dS4=; b=WZ6gwcgXXrZTGL/F8JUXtHf+LSWunbAfRYiZD7gqc7OTj9zRnk5yCcugkSxBHtyI67Aq4QSljGylLQZfI6gDSHKWO2vf3bjDpFv1Go2uZkvqSMkOgTZ6PJ6ptcFFMQ8jZwRVIfmVZAhwkDbctVtdfEnSoDU50hvUNRE/3alBngw=
X-HE-Tag: 1798661308-482091
X-HE-Meta: U2FsdGVkX18ynYzwVZOu1ESM5pl5ZEotxz7drmDARbcJ2xoCoeF3dZLX+TpxZ7gasLz2kKuOYVzzX2x2PPzULR/PGeq5eg/6FDCmLqLLIeogJ/X1aAc5x3N0XgFYJ396qMyTtt+Zsuxcc0ds4W6Tut81pJ3ZMpMrS3/PO+CW1KEiE0j0RNXhrgcP2hSEN/mkfwNGHsgEpwbEmKyLU27tQDgbX/c/3cwpRhPcq2VDilHeCdT8bnJ23p9gYHQLaz7QyBMTRAVkh2IHvmamLnaCTy1u94upOqS0qyqnCVq/cAmcQmiFi4w1bNz6J30Y9pfPFLEaz83bMgtNC4BTmH1f7DG2ZGWRXXbc

On Thu, 17 Dec 2026 06:01:31 +0000
sashiko-bot@kernel.org wrote:

> > diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> > index 90ab3c1a205ef..b77ba40589c46 100644
> > --- a/kernel/unwind/user.c
> > +++ b/kernel/unwind/user.c  
> 
> [ ... ]
> 
> > @@ -90,11 +292,35 @@ static int unwind_user_next(struct unwind_user_state *state)
> >  	if (state->done)
> >  		return -EINVAL;
> >  
> > +	if (state->nr_signals < UNWIND_USER_MAX_SIGNALS &&
> > +	    unwind_user_sigreturn(state)) {
> > +		state->sp_valid = true;
> > +		state->nr_signals++;
> > +		return 0;
> > +	}
> > +	if (state->done) {
> > +		state->current_type = UNWIND_USER_TYPE_NONE;
> > +		return -EINVAL;
> > +	}
> > +
> >  	for_each_set_bit(bit, &iter_mask, NR_UNWIND_USER_TYPE_BITS) {
> >  		enum unwind_user_type type = BIT(bit);
> >  
> >  		state->current_type = type;
> >  		switch (type) {
> > +		case UNWIND_USER_TYPE_CFI: {
> > +			struct unwind_user_frame frame;
> > +			bool signal = false;
> > +
> > +			if (!unwind_user_next_cfi(state, &frame, &signal) &&
> > +			    !unwind_user_next_common(state, &frame, signal)) {
> > +				state->sp_valid = true;
> > +				return 0;
> > +			}
> > +			if (state->done)
> > +				break;
> > +			continue;
> > +		}
> >  		case UNWIND_USER_TYPE_FP:
> >  			if (!unwind_user_next_fp(state))
> >  				return 0;  
> 
> [Severity: Low]
> Should -EINTR from unwind_user_next_cfi() abort the stack walk instead of
> falling back to UNWIND_USER_TYPE_FP?
> 
> find_user_eh_frame_hdr() returns -EINTR when mmap_read_lock_killable() sees
> a fatal signal, and unwind_user_next_cfi() propagates it without setting
> state->done.  Falling through to FP unwinding can keep walking a dying task
> and record bogus frames; setting state->done = true on -EINTR would stop it.

Would it be bogus frames?

The FP would likely fail anyway though. :-/

> 
> > diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
> > new file mode 100644
> > index 0000000000000..7de53f0f53b78
> > --- /dev/null
> > +++ b/kernel/unwind/user_cfi.c  
> 
> [ ... ]
> 
> > +static int find_user_eh_frame_hdr(struct unwind_user_state *state,
> > +				  unsigned long ip,
> > +				  struct dwarf_cfi_user_hdr *out_hdr)
> > +{  
> 
> [ ... ]
> 
> > +	seq_valid = mmap_lock_speculate_try_begin(mm, &seq);
> > +	if (cache) {
> > +		if (!seq_valid) {
> > +			cfi_cache_reset(cache, /*mm=*/NULL, 0, 0, 0);
> > +		} else if (cache->mm != mm || cache->exec_id != exec_id ||
> > +			   cache->mm_seq != seq || cache->ws != state->ws) {
> > +			cfi_cache_reset(cache, mm, exec_id, seq, state->ws);
> > +		} else {
> > +			for (i = 0; i < ARRAY_SIZE(cache->entries); i++) {
> > +				const struct unwind_user_cfi_cache *c =
> > +					&cache->entries[i];
> > +
> > +				if (!c->vma_end)
> > +					break;
> > +				if (ip >= c->vma_start && ip < c->vma_end) {
> > +					cache->referenced |= BIT(i);
> > +					if (!c->hdr.hdr_uaddr)
> > +						return -ENOENT;
> > +					*out_hdr = c->hdr;
> > +					return 0;
> > +				}
> > +			}
> > +		}
> > +	}  
> 
> [Severity: Low]
> Can 32-bit wraparound of mm->mm_lock_seq cause a stale cfi_cache hit here?
> 
> unwind_reset_info() keeps cfi_cache across kernel exits, and
> vma_end_write_all() handles 32-bit mm->mm_lock_seq wraparound after 2^31
> mmap write-lock cycles by resetting VMA seqcounts, without invalidating
> per-task cfi_cache tables.
> 
> If a thread populates cfi_cache, stays idle across 2^31 mmap write-lock
> cycles that remap a cached executable VMA, and then unwinds at the wrapped
> sequence number, find_user_eh_frame_hdr() reuses the stale entry and
> produces an incorrect or truncated stack trace.
> 

Well, that's a 1 in 4 billion chance of happening and the worse that can
happen is a truncated or incorrect stack. We could add some logic to handle
this, but I'm not really sure it is necessary.

-- Steve
